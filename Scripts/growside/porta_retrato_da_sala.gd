extends RefCounted
class_name PortaRetratoDaSala

## Fatia 504: o porta-retrato de moldura dourada que fica
## na mesinha da sala VIP, comprado por R$370: cada
## presença VIP com a foto da vó na moldura rende +R$11
## da bênção de quem olha e faz o sinal da cruz sorrindo.

const PRECO_PORTARETRATO := 370
const GORJETA_PORTARETRATO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PORTARETRATO):
		return false
	comprado = true
	return true

static func gorjeta_porta_retrato() -> int:
	if comprado:
		return GORJETA_PORTARETRATO
	return 0
