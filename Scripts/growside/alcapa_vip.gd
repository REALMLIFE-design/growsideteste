extends RefCounted
class_name AlcapaDoVip

## Fatia 731: cada visita rende +R$11
## a alcapa que segurava o casaco da Dona Sol no camarote

const PRECO_ALCAPA := 1051
const GORJETA_ALCAPA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ALCAPA):
		return false
	comprada = true
	return true

static func gorjeta_alcapa() -> int:
	if comprada:
		return GORJETA_ALCAPA
	return 0
