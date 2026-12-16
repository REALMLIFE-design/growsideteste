extends RefCounted
class_name BilheteDoPremio

## Fatia 616: o bilhete premiado
## que ninguem viu, comprado por
## R$706: cada visita rende +R$11
## do numero que da
## sorte.

const PRECO_BILHETE := 706
const GORJETA_BILHETE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BILHETE):
		return false
	comprada = true
	return true

static func gorjeta_bilhete() -> int:
	if comprada:
		return GORJETA_BILHETE
	return 0
