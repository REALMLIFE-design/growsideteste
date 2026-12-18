class_name PipaDeVinhoDaAdega
extends RefCounted

## Fatia 2020: a pipa de vinho da adega descansou na sombra da casa com as argolas firmes de sempre e o fregues que provou da pipa de vinho da adega e cada visita rendia prata

const PRECO_PIPAVINHO := 4909
const GORJETA_PIPAVINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPAVINHO)
	comprada = true

static func gorjeta_pipavinho() -> int:
	return GORJETA_PIPAVINHO if comprada else 0
