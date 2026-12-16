extends RefCounted
class_name FerradurinhaDaSorte

## Fatia 795: cada visita rende +R$11
## a ferradurinha pregada na porta que o povo dizia que puxava freguesia

const PRECO_FERRADURINHA := 1243
const GORJETA_FERRADURINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FERRADURINHA):
		return false
	comprada = true
	return true

static func gorjeta_ferradurinha() -> int:
	if comprada:
		return GORJETA_FERRADURINHA
	return 0
