extends RefCounted
class_name PregosDaPlaca

## Fatia 571: o pacote de pregos galvanizados
## que firma a placa na parede pra não entortar
## com o vento, comprado por R$571: cada recado
## rende +R$11 da gorjeta da placa que ficou
## reta e legível pra sempre.

const PRECO_PREGOS := 571
const GORJETA_PREGOS := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PREGOS):
		return false
	comprada = true
	return true

static func gorjeta_pregos() -> int:
	if comprada:
		return GORJETA_PREGOS
	return 0
