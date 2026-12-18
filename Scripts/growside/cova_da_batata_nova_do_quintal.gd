class_name CovaDaBatataNovaDoQuintal
extends RefCounted

## Fatia 3006: a cova da batata nova do quintal soltou as peladinhas na terra fofa do inverno e a visita que colheu a batata nova da cova levou a panela do cozido e cada visita rendia prata

const PRECO_COVABATATANOVA := 7867
const GORJETA_COVABATATANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABATATANOVA)
	comprada = true

static func gorjeta_covabatatanova() -> int:
	return GORJETA_COVABATATANOVA if comprada else 0
