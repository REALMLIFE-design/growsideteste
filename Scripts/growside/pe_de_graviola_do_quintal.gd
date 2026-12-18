class_name PéDeGraviolaDoQuintal
extends RefCounted

## Fatia 1591: o pé de graviola do quintal pendurava o fruto pesado da sombra e a visita que colhia a graviola levava o suco da tarde gelado e cada visita rendia prata

const PRECO_graviola := 3622
const GORJETA_graviola := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_graviola)
	comprada = true

static func gorjeta_graviola() -> int:
	return GORJETA_graviola if comprada else 0
