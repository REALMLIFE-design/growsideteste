extends RefCounted
class_name PeDeCabraDoQuintal

## Fatia 762: cada visita rende +R$11
## o pe de cabra que arrancava toco e abria espaco pra horta crescer

const PRECO_PEDECABRA := 1144
const GORJETA_PEDECABRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PEDECABRA):
		return false
	comprada = true
	return true

static func gorjeta_pedecabra() -> int:
	if comprada:
		return GORJETA_PEDECABRA
	return 0
