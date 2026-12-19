class_name EspetoDoCaldoDoBar
extends RefCounted

## Fatia 3153: o espeto do caldo do bar de ponta arredondada mexeu a panela da sopa sem arrancar o fundo e a visita que provou com o espeto do caldo confirmou o tempero antes de servir e cada visita rendia prata

const PRECO_ESPETOCALDO := 8308
const GORJETA_ESPETOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPETOCALDO)
	comprada = true

static func gorjeta_espetocaldo() -> int:
	return GORJETA_ESPETOCALDO if comprada else 0
