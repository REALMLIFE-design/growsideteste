extends RefCounted
class_name PitangaDaRifa

## Fatia 851: cada visita rende +R$11
## o saquinho de pitanga que a vovó entregava junto com o bilhete premiado da rifa

const PRECO_PITANGA := 1411
const GORJETA_PITANGA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PITANGA):
		return false
	comprada = true
	return true

static func gorjeta_pitanga() -> int:
	if comprada:
		return GORJETA_PITANGA
	return 0
