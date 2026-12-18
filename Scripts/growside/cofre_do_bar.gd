class_name CofreDoBar
extends RefCounted

## Fatia 1463: o cofre de lata embaixo do balcão do bar guardava o troco da semana e a visita que ouvia o cofre rangendo sabia que a conta do freguês tava paga e cada visita rendia prata

const PRECO_cofre := 3238
const GORJETA_cofre := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cofre)
	comprada = true

static func gorjeta_cofre() -> int:
	return GORJETA_cofre if comprada else 0
