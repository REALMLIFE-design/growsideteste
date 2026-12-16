extends RefCounted
class_name GuardanapoDaDona

## Fatia 379: o guardanapo de pano bordado que a Dona Sol guarda
## na gaveta da sala, comprado no celular por R$220: entrega
## servida com guardanapo de pano tem jeito de casa grande e
## rende a gorjeta do capricho.

const PRECO_GUARDANAPO := 220
const GORJETA_CAPRICHO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GUARDANAPO):
		return false
	comprada = true
	return true

static func gorjeta_capricho() -> int:
	if comprada:
		return GORJETA_CAPRICHO
	return 0
