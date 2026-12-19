class_name VaralDeArameDoQuintal
extends RefCounted

## Fatia 2511: O varal de arame do quintal, torto entre dois postes, que estende camisa de domingo e pano de prato de segunda.

const PRECO_vararame := 6382
const GORJETA_vararame := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vararame)
	comprada = true

static func gorjeta_vararame() -> int:
	return GORJETA_vararame if comprada else 0
