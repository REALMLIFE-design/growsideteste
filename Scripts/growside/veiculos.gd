extends RefCounted
class_name Veiculos

const MODELOS := {
	"hatchback": {"consumo_base": 0.018, "capacidade_tanque": 40.0, "categoria": "C"},
	"sedan": {"consumo_base": 0.022, "capacidade_tanque": 50.0, "categoria": "B"},
	"taxi": {"consumo_base": 0.025, "capacidade_tanque": 55.0, "categoria": "B"},
	"stationwagon": {"consumo_base": 0.028, "capacidade_tanque": 65.0, "categoria": "A"},
	"police": {"consumo_base": 0.030, "capacidade_tanque": 60.0, "categoria": "A+"},
	"sport": {"consumo_base": 0.032, "capacidade_tanque": 55.0, "categoria": "S"},
}
const PECAS := ["motor", "suspensao", "freios", "transmissao", "turbo"]
const BONUS_PECAS := {
	"motor": 0.12,
	"suspensao": 0.08,
	"freios": 0.10,
	"transmissao": 0.09,
	"turbo": 0.15,
}
const BASE_CATEGORIA := {"C": 0.85, "B": 0.95, "A": 1.05, "A+": 1.15, "S": 1.25}
const LITROS_POR_GALAO := 20.0
const MULTIPLICADOR_NPC := 1.5
const DESGASTE_POR_SEGUNDO := 0.002

static var estados := {}
static var carro_ativo: Node = null

static func dados_modelo(model_hash: String) -> Dictionary:
	return MODELOS.get(model_hash, MODELOS["sedan"]).duplicate(true)

static func capacidade_tanque(model_hash: String) -> float:
	return float(dados_modelo(model_hash)["capacidade_tanque"])

static func categoria_modelo(model_hash: String) -> String:
	return str(dados_modelo(model_hash)["categoria"])

static func fator_uso(aceleracao: float, rpm: float) -> float:
	var aceleracao_util := clampf(absf(aceleracao), 0.0, 1.0)
	var rpm_util := clampf(rpm, 0.0, 7000.0) / 7000.0
	return clampf(0.25 + aceleracao_util * 0.75 + rpm_util * 0.5, 0.25, 1.5)

static func consumo(model_hash: String, aceleracao: float, rpm: float, is_npc: bool) -> float:
	var multiplicador := MULTIPLICADOR_NPC if is_npc else 1.0
	return float(dados_modelo(model_hash)["consumo_base"]) * fator_uso(aceleracao, rpm) * multiplicador

static func abastecer_bomba(veiculo: Dictionary, litros: float) -> float:
	var modelo := str(veiculo.get("model_hash", "sedan"))
	var capacidade := capacidade_tanque(modelo)
	var atual := clampf(float(veiculo.get("combustivel", 0.0)), 0.0, capacidade)
	var transferencia := clampf(maxf(litros, 0.0), 0.0, capacidade - atual)
	veiculo["combustivel"] = atual + transferencia
	return transferencia

static func abastecer_galao(veiculo: Dictionary, inventario: Dictionary) -> float:
	var galoes := maxi(int(inventario.get("combustivel", 0)), 0)
	if galoes <= 0:
		return 0.0
	var transferencia := abastecer_bomba(veiculo, LITROS_POR_GALAO)
	if transferencia > 0.0:
		inventario["combustivel"] = galoes - 1
	return transferencia

static func multiplicadores(tunagem: Dictionary, integridade: Dictionary) -> Dictionary:
	var resultado := {}
	for peca in PECAS:
		if not bool(tunagem.get(peca, false)):
			resultado[peca] = 1.0
		else:
			var integ := clampf(float(integridade.get(peca, 1.0)), 0.0, 1.0)
			resultado[peca] = 1.0 + float(BONUS_PECAS[peca]) * integ
	return resultado

static func handling(model_hash: String, tunagem: Dictionary, integridade: Dictionary) -> Dictionary:
	var base := float(BASE_CATEGORIA.get(categoria_modelo(model_hash), 0.95))
	var partes := multiplicadores(tunagem, integridade)
	var media := 0.0
	for peca in PECAS:
		media += float(partes[peca])
	media /= float(PECAS.size())
	var resultado := {
		"categoria": base,
		"tunagem": 1.0 if tunagem.is_empty() else media,
		"geral": base * media,
	}
	for peca in PECAS:
		resultado[peca] = base * float(partes[peca])
	return resultado

static func desgastar(tunagem: Dictionary, integridade: Dictionary, aceleracao: float, delta: float) -> void:
	if tunagem.is_empty():
		return
	var uso := clampf(absf(aceleracao), 0.0, 1.0)
	for peca in PECAS:
		if bool(tunagem.get(peca, false)):
			var atual := clampf(float(integridade.get(peca, 1.0)), 0.0, 1.0)
			integridade[peca] = clampf(atual - DESGASTE_POR_SEGUNDO * uso * maxf(delta, 0.0), 0.0, 1.0)

static func viaturas_por_carro(categoria: String) -> int:
	return 3 if categoria in ["A+", "S"] else 2

static func handling_pursuit(categoria: String) -> Dictionary:
	var base := float(BASE_CATEGORIA.get(categoria, 0.95))
	return {
		"velocidade": base * 1.08,
		"estabilidade": clampf(1.25 - base * 0.12, 0.75, 1.20),
		"frenagem": clampf(0.90 + base * 0.10, 0.90, 1.20),
	}

static func _dicionario(valor: Variant) -> Dictionary:
	if typeof(valor) == TYPE_DICTIONARY:
		return valor.duplicate(true)
	return {}

static func registrar_estado(estado_id: String, veiculo: Node) -> void:
	if estado_id.is_empty() or not is_instance_valid(veiculo):
		return
	estados[estado_id] = {
		"model_hash": str(veiculo.get("model_hash")),
		"combustivel": maxf(float(veiculo.get("combustivel")), 0.0),
		"integridade": _dicionario(veiculo.get("integridade")),
		"tunagem": _dicionario(veiculo.get("tunagem")),
	}

static func estado(estado_id: String) -> Dictionary:
	return _dicionario(estados.get(estado_id, {}))

static func carregar_estados(valor: Variant) -> void:
	estados.clear()
	if typeof(valor) != TYPE_DICTIONARY:
		return
	for estado_id in valor:
		var item: Variant = valor[estado_id]
		if typeof(item) != TYPE_DICTIONARY:
			continue
		estados[str(estado_id)] = {
			"model_hash": str(item.get("model_hash", "sedan")),
			"combustivel": maxf(float(item.get("combustivel", 0.0)), 0.0),
			"integridade": _dicionario(item.get("integridade", {})),
			"tunagem": _dicionario(item.get("tunagem", {})),
		}
