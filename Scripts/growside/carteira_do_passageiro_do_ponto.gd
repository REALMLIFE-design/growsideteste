class_name CarteiraDoPassageiroDoPonto
extends RefCounted

## Fatia 3047: a carteira do passageiro do ponto de couro rasgado guardava o passe do mês dobrado em quatro e a visita que achou a carteira do passageiro devolveu com o passe intacto e cada visita rendia prata

const PRECO_CARTEIRAPASSAGEIRO := 7990
const GORJETA_CARTEIRAPASSAGEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARTEIRAPASSAGEIRO)
	comprada = true

static func gorjeta_carteirapassageiro() -> int:
	return GORJETA_CARTEIRAPASSAGEIRO if comprada else 0
