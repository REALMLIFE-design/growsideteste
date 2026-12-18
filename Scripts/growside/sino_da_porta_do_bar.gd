class_name SinoDaPortaDoBar
extends RefCounted

## Fatia 1433: o sino de bronze na porta do bar anunciava cada entrada e a visita que entrava ouvia o ding-dong e a mesa do fundo já gritava senta aqui e cada visita rendia prata

const PRECO_sinoporta := 3148
const GORJETA_sinoporta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sinoporta)
	comprada = true

static func gorjeta_sinoporta() -> int:
	return GORJETA_sinoporta if comprada else 0
