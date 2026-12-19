class_name AbreGarrafaDeBalcãoDoPonto
extends RefCounted

## Fatia 1417: o abre-garrafa parafusado na quina do balcão do ponto abria o refresco da tarde num único gesto e a visita que ouvia o click da tampa já puxava a cadeira e cada visita rendia prata

const PRECO_ABREGARRAFA := 3100
const GORJETA_ABREGARRAFA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABREGARRAFA)
	comprada = true

static func gorjeta_abregarrafa() -> int:
	return GORJETA_ABREGARRAFA if comprada else 0
