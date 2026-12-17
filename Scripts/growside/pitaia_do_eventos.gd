extends RefCounted
class_name PitaiaDoEventos

## Fatia 876: cada visita rende +R$11
## a pitaia exótica que rouba a cena na mesa do evento

const PRECO_PITAIA := 1486
const GORJETA_PITAIA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PITAIA):
		return false
	comprada = true
	return true

static func gorjeta_pitaia() -> int:
	if comprada:
		return GORJETA_PITAIA
	return 0
