class_name XiqueXiqueDoVasoDoQuintal
extends RefCounted

## Fatia 2001: o xique xique do vaso do quintal aguentava o sol de janeiro com o espinho teimoso de sempre e a visita que regou o xique xique do vaso do quintal cuidou da planta da seca e cada visita rendia prata

const PRECO_XIQUEXIQUE := 4852
const GORJETA_XIQUEXIQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_XIQUEXIQUE)
	comprada = true

static func gorjeta_xiquexique() -> int:
	return GORJETA_XIQUEXIQUE if comprada else 0
