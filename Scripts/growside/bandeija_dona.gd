extends RefCounted
class_name BandeijaDaDona

## Fatia 310: a bandeja de prata que a Levi leva na entrega da Dona
## Sol, comprada no celular por R$230: cada entrega no contrato rende
## a gorjeta da prataria pelo capricho da bandeja.

const PRECO_BANDEIJA := 230
const GORJETA_POR_ENTREGA := 13

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANDEIJA):
		return false
	comprada = true
	return true

static func gorjeta_prataria() -> int:
	if comprada:
		return GORJETA_POR_ENTREGA
	return 0
