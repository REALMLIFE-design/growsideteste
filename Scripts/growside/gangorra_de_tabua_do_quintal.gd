class_name GangorraDeTabuaDoQuintal
extends RefCounted

## Fatia 2086: a gangorra de tabua do quintal equilibrou a brincadeira da tarde com o cavalete torto de sempre e a visita que sentou na gangorra de tabua do quintal e cada visita rendia prata

const PRECO_GANGORRATABUA := 5107
const GORJETA_GANGORRATABUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GANGORRATABUA)
	comprada = true

static func gorjeta_gangorratabua() -> int:
	return GORJETA_GANGORRATABUA if comprada else 0
