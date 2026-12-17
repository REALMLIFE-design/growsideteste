extends RefCounted
class_name PanoDoCofre

## Fatia 493: o pano de pó que mora em cima do cofre,
## comprado por R$337: cada depósito com o ferro-velho
## brilhando rende +R$11 do carinho de quem guarda a
## grana num lugar que se respeita.

const PRECO_PANO := 337
const GORJETA_PANO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PANO):
		return false
	comprado = true
	return true

static func gorjeta_pano() -> int:
	if comprado:
		return GORJETA_PANO
	return 0
