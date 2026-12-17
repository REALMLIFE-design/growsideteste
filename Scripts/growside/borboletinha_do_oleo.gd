class_name BorboletinhaDoOleo
extends RefCounted

const PRECO_BORBOLETINHA := 2383
const GORJETA_BORBOLETINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BORBOLETINHA)
	comprada = true

static func gorjeta_oleo() -> int:
	return GORJETA_BORBOLETINHA if comprada else 0
