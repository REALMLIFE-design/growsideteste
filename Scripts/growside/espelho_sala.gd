extends RefCounted
class_name EspelhoDaSala

## Fatia 426: o espelhinho de parede que a Dona Sol achou no bazar,
## comprado no celular por R$230: com a sala espelhando o capricho,
## cada entrega pra Dona Sol rende +R$11 de caixinha da sala vistosa.

const PRECO_ESPELHO := 230
const CAIXINHA_ESPELHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPELHO):
		return false
	comprada = true
	return true

static func caixinha_espelho() -> int:
	if comprada:
		return CAIXINHA_ESPELHO
	return 0
