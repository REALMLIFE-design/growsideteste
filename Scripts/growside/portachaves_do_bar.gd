class_name PortachavesDoBar
extends RefCounted

## Fatia 2518: O portachaves de madeira do bar, pregado atras da porta, com chaves de fregues antigos que nunca mais voltaram buscar.

const PRECO_portchaves := 6403
const GORJETA_portchaves := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portchaves)
	comprada = true

static func gorjeta_portchaves() -> int:
	return GORJETA_portchaves if comprada else 0
