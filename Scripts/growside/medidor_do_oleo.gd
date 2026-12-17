class_name MedidorDoOleo
extends RefCounted

const PRECO_MEDIDOR := 2242
const GORJETA_MEDIDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MEDIDOR)
	comprada = true

static func gorjeta_medidor() -> int:
	return GORJETA_MEDIDOR if comprada else 0
