class_name FarolDaEsquina
extends RefCounted

## Fatia 2349: farol da esquina guiava quem voltava tarde e cada visita rendia prata

const PRECO_FAROL := 5896
const GORJETA_FAROL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAROL)
	comprada = true

static func gorjeta_farol() -> int:
	return GORJETA_FAROL if comprada else 0
