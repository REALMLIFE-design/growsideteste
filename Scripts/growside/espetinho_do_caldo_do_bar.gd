class_name EspetinhoDoCaldoDoBar
extends RefCounted

## Fatia 3068: o espetinho do caldo do bar de madeira rapada provava o tempero antes da tigela sair e a visita que provou com o espetinho do caldo acertou o sal da panela na hora e cada visita rendia prata

const PRECO_ESPETINHOCALDO := 8053
const GORJETA_ESPETINHOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPETINHOCALDO)
	comprada = true

static func gorjeta_espetinhocaldo() -> int:
	return GORJETA_ESPETINHOCALDO if comprada else 0
