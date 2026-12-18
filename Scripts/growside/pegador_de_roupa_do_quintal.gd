class_name PegadorDeRoupaDoQuintal
extends RefCounted

## Fatia 2621: pegador de cabo comprido que alcanca a roda do quintal

const PRECO_PEGADOR := 6712
const GORJETA_PEGADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEGADOR)
	comprada = true

static func gorjeta_pegador() -> int:
	return GORJETA_PEGADOR if comprada else 0
