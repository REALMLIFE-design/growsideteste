class_name PataDeCoelhoDaSorte
extends RefCounted

const PRECO_PATA_DE_COELHO := 2029
const GORJETA_PATA_DE_COELHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PATA_DE_COELHO)
	comprada = true

static func gorjeta_pata_de_coelho() -> int:
	return GORJETA_PATA_DE_COELHO if comprada else 0
