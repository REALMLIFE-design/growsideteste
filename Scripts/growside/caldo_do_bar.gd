class_name CaldoDoBar
extends RefCounted

## Fatia 1823: o caldo do bar esquentava a noite fria no bule do balcão e o fregues que tomava o caldo do bar pedia o pão da casa pra mergulhar e cada visita rendia prata

const PRECO_caldo := 4318
const GORJETA_caldo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caldo)
	comprada = true

static func gorjeta_caldo() -> int:
	return GORJETA_caldo if comprada else 0
