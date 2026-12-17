class_name FoiceDaRifa
extends RefCounted

const PRECO_FOICE := 1765
const GORJETA_FOICE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOICE)
	comprada = true

static func gorjeta_foice() -> int:
	return GORJETA_FOICE if comprada else 0