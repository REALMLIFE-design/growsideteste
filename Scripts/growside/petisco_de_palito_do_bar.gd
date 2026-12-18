class_name PetiscoDePalitoDoBar
extends RefCounted

## Fatia 2023: o petisco de palito do bar rodou na mesa da rodada com o palito atravesado de sempre e o fregues que beliscou o petisco de palito do bar e cada visita rendia prata

const PRECO_PETISCOPALITO := 4918
const GORJETA_PETISCOPALITO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PETISCOPALITO)
	comprada = true

static func gorjeta_petiscopalito() -> int:
	return GORJETA_PETISCOPALITO if comprada else 0
