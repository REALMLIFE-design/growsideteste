extends RefCounted
class_name Moradias

## Subir de casa: do trailer no fim da quadra ate a cobertura com
## vista pra cidade inteira. O usuario manda: "vai mudando de casa
## em casa, mas vai ter mais ganho". Cada moradia custa caro e paga
## na hora certa: bairro melhor gera menos Calor e o quintal rende
## mais. A ordem e fixa — ninguem pula a fila da quebrada.

const ORDEM := ["trailer", "kitnet", "casa", "cobertura"]

const PRECOS := {
	"trailer": 0,
	"kitnet": 1000,
	"casa": 2500,
	"cobertura": 6000,
}

const FICHAS := {
	"trailer": "O comeco de tudo. Backyard pequeno, vizinho de olho, mas e teu.",
	"kitnet": "R$ 1000 — umasso acima: o Calor gerado cai 10% e a colheita rende +R$20.",
	"casa": "R$ 2500 — backyard de verdade: o Calor gerado cai 20% e a colheita rende +R$50.",
	"cobertura": "R$ 6000 — vista pra cidade que tu domina: o Calor gerado cai 30% e a colheita rende +R$100.",
}

const FATORES_CALOR := {
	"trailer": 1.0,
	"kitnet": 0.9,
	"casa": 0.8,
	"cobertura": 0.7,
}

const BONUS_COLHEITA := {
	"trailer": 0,
	"kitnet": 20,
	"casa": 50,
	"cobertura": 100,
}

static var atual := "trailer"

static func fator_calor_gerado() -> float:
	return float(FATORES_CALOR.get(atual, 1.0))

static func bonus_colheita() -> int:
	return int(BONUS_COLHEITA.get(atual, 0))

static func seguinte() -> String:
	var indice := ORDEM.find(atual)
	if indice < 0 or indice >= ORDEM.size() - 1:
		return ""
	return str(ORDEM[indice + 1])

static func preco_seguinte() -> int:
	var casa := seguinte()
	if casa.is_empty():
		return -1
	# Fatia 106 (Chave do Varal): o preco da porta ja sai com o desconto do varal.
	return ChaveDoVaral.preco_moradia(int(PRECOS[casa]))

static func mudar() -> bool:
	var casa := seguinte()
	if casa.is_empty():
		return false
	# Fatia 106 (Chave do Varal): morador conhecido paga 15% menos na porta.
	if not Grana.gastar(ChaveDoVaral.preco_moradia(int(PRECOS[casa]))):
		return false
	atual = casa
	return true
