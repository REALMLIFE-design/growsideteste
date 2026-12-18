class_name PaletaDoBarrilDoAdego
extends RefCounted

## Fatia 3260: paleta de madeira que mexe a bebida sem arrancar o fundo

const PRECO_PALETABARRIL := 8629
const GORJETA_PALETABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALETABARRIL)
	comprada = true

static func gorjeta_paletabarril() -> int:
	return GORJETA_PALETABARRIL if comprada else 0
