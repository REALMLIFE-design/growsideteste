extends RefCounted
class_name CinzeiroDoChefao

## Fatia 669: cada visita rende +R$11
## o cinzeiro que marcava as decisoes da mesa

const PRECO_CINZEIRO := 865
const GORJETA_CINZEIRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CINZEIRO):
		return false
	comprada = true
	return true

static func gorjeta_cinzeiro() -> int:
	if comprada:
		return GORJETA_CINZEIRO
	return 0
