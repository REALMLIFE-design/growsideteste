class_name NinhoDaAndorinhaDoQuintal
extends RefCounted

## Fatia 2041: o ninho da andorinha do quintal acolheu a ninhada da primavera com o barro secado de sempre e a visita que olhou o ninho da andorinha do quintal e cada visita rendia prata

const PRECO_NINHOANDORINHA := 4972
const GORJETA_NINHOANDORINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NINHOANDORINHA)
	comprada = true

static func gorjeta_ninhoandorinha() -> int:
	return GORJETA_NINHOANDORINHA if comprada else 0
