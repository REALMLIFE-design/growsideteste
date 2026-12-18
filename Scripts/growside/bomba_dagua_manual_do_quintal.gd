class_name BombaDaguaManualDoQuintal
extends RefCounted

## Fatia 2426: A bomba de alavanca no meio do quintal, que canta um guincho velho a cada bombada e deixa a agua mais fresca que da geladeira.

const PRECO_bomba := 6127
const GORJETA_bomba := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bomba)
	comprada = true

static func gorjeta_bomba() -> int:
	return GORJETA_bomba if comprada else 0
