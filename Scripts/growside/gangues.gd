extends Node
## Gangues - Sistema de gangues e territórios.
##
## Permite ao jogador criar/joinar uma gangue, controlar territórios,
## recrutar membros e gerar renda passiva.

@export var gangue_nome: String = "Sindicato"
@export var cor_marca: Color = Color(1, 0, 0)
@export var territorio_inicial: Vector3 = Vector3(0, 0, 0)

# Estado da gangue
var gangue_ativa: bool = false
var membros_da_gangue: Array = []
var territorios_controlados: Dictionary = {} # area_id -> {renda, defesa}
var renda_passiva_por_territorio: float = 50.0
var tempo_ate_proximo_rendimento: float = 60.0
var _tempo_acumulado: float = 0.0

# UI references
var _hud_label: Label = null
var _player: Node = null

func push_debug(msg: String) -> void:
	print(msg)

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("Player")
	# Verificar se já tem gangue salva
	_carregar_estado_da_gangue()
	push_debug("Gangues: Sistema inicializado - " + gangue_nome)
	_solicitar_rendimento()

## Recrutar um novo membro
func recrutar_membro(nome: String, classe: String) -> Dictionary:
	if gangue_ativa and len(membros_da_gangue) >= 5:
		return {"sucesso": false, "motivo": "Limite máximo de 5 membros atingido"}
	
	var membro := {
		"nome": nome,
		"classe": classe,
		"nivel": 1,
		"fidelidade": 100,
		"ativo": true
	}
	
	membros_da_gangue.append(membro)
	_carregar_estado_da_gangue()
	
	return {"sucesso": true, "membro": nome, "total_membros": len(membros_da_gangue)}
	
func demitir_membro(nome: String) -> Dictionary:
	for i in membros_da_gangue.size():
		var membro: Dictionary = membros_da_gangue[i]
		if membro["nome"] == nome:
			membros_da_gangue.remove_at(i)
			_carregar_estado_da_gangue()
			return {"sucesso": true, "motivo": "Membro " + nome + " demitido"}
	
	return {"sucesso": false, "motivo": "Membro " + nome + " nao encontrado"}

## Controlar um território
func reclamar_territorio(area_id: String, posicao: Vector3) -> Dictionary:
	if not gangue_ativa:
		return {"sucesso": false, "motivo": "Nao ha gangue ativa"}
	
	# Verificar se ja controla este territorio
	if territorios_controlados.has(area_id):
		return {"sucesso": false, "motivo": "Ja controla este territorio"}
	
	# Custo para reclamar territorio
	var custo := 1000
	if not _player_has_money(custo):
		return {"sucesso": false, "motivo": "Dinheiro insuficiente! Precisa de $" + str(custo)}
	
	# Descontar dinheiro
	_player.add_money(-custo)
	
	# Adicionar território
	territorios_controlados[area_id] = {
		"posicao": posicao,
		"renda": renda_passiva_por_territorio,
		"defesa": 50,
		"dono": gangue_nome
	}
	
	_carregar_estado_da_gangue()
	
	return {"sucesso": true, "territorio": area_id, "renda": renda_passiva_por_territorio}
	
func soltar_territorio(area_id: String) -> Dictionary:
	if not territorios_controlados.has(area_id):
		return {"sucesso": false, "motivo": "Nao controla este territorio"}
	
	territorios_controlados.erase(area_id)
	_carregar_estado_da_gangue()
	
	return {"sucesso": true, "motivo": "Territorio solto"}
	
## Renderizar renda passiva
func _solicitar_rendimento() -> void:
	_tempo_acumulado = 0.0

func _process(delta: float) -> void:
	if not gangue_ativa:
		return
	
	_tempo_acumulado += delta
	if _tempo_acumulado >= tempo_ate_proximo_rendimento:
		_tempo_acumulado = 0.0
		var total_renda := 0.0
		
		for area_id in territorios_controlados.keys():
			var territorio: Dictionary = territorios_controlados[area_id]
			if _player != null and _player.has_method("add_money"):
				_player.add_money(int(territorio["renda"]))
			total_renda += float(territorio["renda"])
			# Reduzir defesa com o tempo (pode ser atacado)
			territorio["defesa"] = maxf(0, float(territorio["defesa"]) - 5)
		
		if total_renda > 0:
			push_debug("Gangues: Renda passiva de $" + str(int(total_renda)) + " recebida de " + str(territorios_controlados.size()) + " territorios")
	
## Verificar se jogador tem dinheiro
func _player_has_money(custo: int) -> bool:
	if _player and _player.has_method("get_dinheiro"):
		return _player.get_dinheiro() >= custo
	return false

## Carregar estado salvo
func _carregar_estado_da_gangue() -> void:
	var save_data := {}
	if FileAccess.file_exists("user://gangue_estado.json"):
		var fa := FileAccess.open("user://gangue_estado.json", FileAccess.READ)
		if fa != null:
			var txt := fa.get_as_text()
			fa.close()
			var parsed: Variant = JSON.parse_string(txt)
			if parsed is Dictionary:
				save_data = parsed
	
	if save_data.has("gangue_nome"):
		gangue_nome = save_data["gangue_nome"]
	if save_data.has("gangue_ativa"):
		gangue_ativa = save_data["gangue_ativa"]
	if save_data.has("membros"):
		membros_da_gangue = save_data["membros"]
	if save_data.has("territorios"):
		territorios_controlados = save_data["territorios"]
	
	# Atualizar UI se houver label
	if _hud_label:
		_hud_label.text = "Gangue: " + gangue_nome + " | Membros: " + str(len(membros_da_gangue)) + "/" + str(territorios_controlados.size() + 1) + " territórios"

## Salvar estado
func _salvar_estado() -> void:
	var data := {
		"gangue_nome": gangue_nome,
		"gangue_ativa": gangue_ativa,
		"membros": membros_da_gangue,
		"territorios": territorios_controlados
	}
	var fa := FileAccess.open("user://gangue_estado.json", FileAccess.WRITE)
	if fa == null:
		push_error("Gangues: Falha ao salvar estado: " + str(FileAccess.get_open_error()))
		return
	fa.store_string(JSON.stringify(data))
	fa.close()

func get_territorios() -> Dictionary:
	return territorios_controlados.duplicate()

func get_membros() -> Array:
	return membros_da_gangue.duplicate()
