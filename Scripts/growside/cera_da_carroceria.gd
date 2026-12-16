extends RefCounted
class_name CeraDaCarroceria

## Fatia 495: a cera de camurça que brilha a carroceria no
## baile do som, comprada por R$343: cada som tocado com o
## carro espelhando a lua rende +R$11 da torcida que
## chega perto pra ver o reflexo.

const PRECO_CERA := 343
const GORJETA_CERA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CERA):
		return false
	comprado = true
	return true

static func gorjeta_cera() -> int:
	if comprado:
		return GORJETA_CERA
	return 0
