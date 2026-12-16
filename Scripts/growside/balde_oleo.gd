extends RefCounted
class_name BaldeDoOleo

## Fatia 624: o balde que recolhe
## o usado sem derramar, comprado
## por R$730: cada visita rende +R$11
## do motor que nunca
## trava.

const PRECO_BALDE := 730
const GORJETA_BALDE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALDE):
		return false
	comprada = true
	return true

static func gorjeta_balde() -> int:
	if comprada:
		return GORJETA_BALDE
	return 0
