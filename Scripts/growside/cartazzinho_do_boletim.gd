extends RefCounted
class_name CartazzinhoDoBoletim

## Fatia 817: cada visita rende +R$11
## o cartazzinho de papel pardo que anunciava o boletim na porta

const PRECO_CARTAZZINHO := 1309
const GORJETA_CARTAZZINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTAZZINHO):
		return false
	comprada = true
	return true

static func gorjeta_cartazzinho() -> int:
	if comprada:
		return GORJETA_CARTAZZINHO
	return 0
