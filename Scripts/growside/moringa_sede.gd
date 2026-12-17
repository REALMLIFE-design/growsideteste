extends RefCounted
class_name MoringaDaSede

## Fatia 711: cada visita rende +R$11
## a moringa de barro que mantinha a agua fresca da manha a noite

const PRECO_MORINGA := 991
const GORJETA_MORINGA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MORINGA):
		return false
	comprada = true
	return true

static func gorjeta_moringa() -> int:
	if comprada:
		return GORJETA_MORINGA
	return 0
