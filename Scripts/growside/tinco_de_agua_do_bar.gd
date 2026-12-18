class_name TincoDeAguaDoBar
extends RefCounted

## Fatia 2538: O tinco de agua do bar, no canto do balcao, com caneca de esmalte que todo mundo bebe sem pedir licenca.

const PRECO_tinagua := 6463
const GORJETA_tinagua := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tinagua)
	comprada = true

static func gorjeta_tinagua() -> int:
	return GORJETA_tinagua if comprada else 0
