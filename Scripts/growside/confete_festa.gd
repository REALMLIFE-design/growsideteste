extends RefCounted
class_name ConfeteDaFesta

## Fatia 615: o confete que cobre
## o salao inteiro, comprado por
## R$703: cada visita rende +R$11
## do brilho que cai
## do teto.

const PRECO_CONFETE := 703
const GORJETA_CONFETE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CONFETE):
		return false
	comprada = true
	return true

static func gorjeta_confete() -> int:
	if comprada:
		return GORJETA_CONFETE
	return 0
