class_name CintoDoPassageiroDoPonto
extends RefCounted

## Fatia 3077: o cinto do passageiro do ponto de fivela torta segurou a mochila na freada da curva e a visita que abrochou o cinto do passageiro desceu sem perder a moeda nenhuma e cada visita rendia prata

const PRECO_CINTOPASSAGEIRO := 8080
const GORJETA_CINTOPASSAGEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINTOPASSAGEIRO)
	comprada = true

static func gorjeta_cintopassageiro() -> int:
	return GORJETA_CINTOPASSAGEIRO if comprada else 0
