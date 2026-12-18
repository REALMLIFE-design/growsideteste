class_name ViveiroDeMudasDoQuintal
extends RefCounted

## Fatia 1551: o viveiro de mudas do quintal criava a muda pra horta do vizinho e a visita que levava a muda voltava com a cesta da colheita e cada visita rendia prata

const PRECO_viveiro := 3502
const GORJETA_viveiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_viveiro)
	comprada = true

static func gorjeta_viveiro() -> int:
	return GORJETA_viveiro if comprada else 0
