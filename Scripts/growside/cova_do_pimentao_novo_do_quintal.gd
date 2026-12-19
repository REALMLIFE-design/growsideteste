class_name CovaDoPimentaoNovoDoQuintal
extends RefCounted

## Fatia 3156: a cova do pimentao novo do quintal balançou o pé no vento da manha da terra arenosa e a visita que colheu o pimentao novo da cova recheou o almoço do domingo inteiro e cada visita rendia prata

const PRECO_COVAPIMENTAONOVO := 8317
const GORJETA_COVAPIMENTAONOVO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPIMENTAONOVO)
	comprada = true

static func gorjeta_covapimentaonovo() -> int:
	return GORJETA_COVAPIMENTAONOVO if comprada else 0
