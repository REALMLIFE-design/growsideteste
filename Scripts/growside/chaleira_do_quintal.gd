class_name ChaleiraDoQuintal
extends RefCounted

## Fatia 3657: Chaleira do Quintal, A chaleira do quintal fervia o cha da tarde para a visita da dona..

const PRECO_CHA := 9320
const GORJETA_CHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHA)
	comprada = true

static func gorjeta_cha() -> int:
	return GORJETA_CHA if comprada else 0
