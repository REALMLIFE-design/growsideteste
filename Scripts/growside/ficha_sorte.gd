extends RefCounted
class_name FichaDaSorte

## Fatia 652: cada visita rende +R$11
## a ficha que o bingo guardou de lado

const PRECO_FICHA := 814
const GORJETA_FICHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FICHA):
		return false
	comprada = true
	return true

static func gorjeta_ficha() -> int:
	if comprada:
		return GORJETA_FICHA
	return 0
