class_name LampiaoDeNaquimDaEsquina
extends RefCounted

## Fatia 2114: o lampiao de naquim da esquina clareou a volta da noite com a chama trêmula de sempre e a visita que acendeu o lampiao de naquim da esquina e cada visita rendia prata

const PRECO_LAMPIONAQUIM := 5191
const GORJETA_LAMPIONAQUIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPIONAQUIM)
	comprada = true

static func gorjeta_lampionaquim() -> int:
	return GORJETA_LAMPIONAQUIM if comprada else 0
