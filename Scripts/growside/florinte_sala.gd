extends RefCounted
class_name FlorinteDaSala

## Fatia 475: o florinte de barro que a Dona Sol deixa
## no aparador da sala, comprado por R$311: cada entrega
## com o arranjo no aparador rende +R$10 do perfume da sala.

const PRECO_FLORINTE := 311
const CAIXINHA_FLORINTE := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FLORINTE):
		return false
	comprada = true
	return true

static func caixinha_florinte() -> int:
	if comprada:
		return CAIXINHA_FLORINTE
	return 0
