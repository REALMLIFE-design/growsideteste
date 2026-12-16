extends RefCounted
class_name PastilhaDaEsquina

## Fatia 515: a pastilha de vidro colorido que entra no
## mosaico da parede da esquina, comprado por R$403: cada
## discórdia acalmada com o mosaico brilhando rende +R$11
## da gorjeta da quadra que parou pra olhar.

const PRECO_PASTILHA := 403
const GORJETA_PASTILHA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PASTILHA):
		return false
	comprado = true
	return true

static func gorjeta_pastilha() -> int:
	if comprado:
		return GORJETA_PASTILHA
	return 0
