extends RefCounted
class_name UrsinhoDaSede

## Fatia 881: cada visita rende +R$11
## o ursinho de pelúcia que aparecia na prateleira da sede

const PRECO_URSINHO := 1501
const GORJETA_URSINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_URSINHO):
		return false
	comprada = true
	return true

static func gorjeta_ursinho() -> int:
	if comprada:
		return GORJETA_URSINHO
	return 0
