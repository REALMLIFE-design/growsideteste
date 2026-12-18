class_name CanecoDoBar
extends RefCounted

## Fatia 2858: o caneco do bar de louza pesada servia o chope do balcao com a espuma na borda e a visita que erguia o caneco do bar brindava com o vizinho da mesa e cada visita rendia prata

const PRECO_CANECO := 7423
const GORJETA_CANECO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANECO)
	comprada = true

static func gorjeta_caneco() -> int:
	return GORJETA_CANECO if comprada else 0
