class_name PedraDeAmolarDoBoletim
extends RefCounted

const PRECO_PEDRA_DE_AMOLAR := 2491
const GORJETA_PEDRA_DE_AMOLAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEDRA_DE_AMOLAR)
	comprada = true

static func gorjeta_boletim() -> int:
	return GORJETA_PEDRA_DE_AMOLAR if comprada else 0
