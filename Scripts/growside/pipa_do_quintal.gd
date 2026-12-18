class_name PipaDoQuintal
extends RefCounted

## Fatia 2196: a pipa do quintal voava no vento da laje no fim de semana e cada visita rendia prata

const PRECO_PIPA := 5437
const GORJETA_PIPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIPA)
	comprada = true

static func gorjeta_pipa() -> int:
	return GORJETA_PIPA if comprada else 0
