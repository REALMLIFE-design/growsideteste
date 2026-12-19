class_name PalhinhaDoBar
extends RefCounted

## Fatia 1643: a palhinha do bar tocava a valsa do provérbio do copo do refresco e o fregues que misturava a dose com a palhinha bebia devagar a tarde e cada visita rendia prata

const PRECO_palhinha := 3778
const GORJETA_palhinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_palhinha)
	comprada = true

static func gorjeta_palhinha() -> int:
	return GORJETA_palhinha if comprada else 0
