class_name PinguelaDoQuintal
extends RefCounted

## Fatia 1786: a pinguela do quintal cruzava o canteiro no caminho do fundo e a visita que pisava na pinguela do quintal chegava na horta sem sujar o sapato e cada visita rendia prata

const PRECO_pinguela := 4207
const GORJETA_pinguela := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pinguela)
	comprada = true

static func gorjeta_pinguela() -> int:
	return GORJETA_pinguela if comprada else 0
