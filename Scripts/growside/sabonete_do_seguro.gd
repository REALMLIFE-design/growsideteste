extends RefCounted
class_name SaboneteDoSeguro

## Fatia 834: cada visita rende +R$11
## o sabonete de coco que lavava a mao cheia de graxa depois de assinar a apolice

const PRECO_SABONETE := 1360
const GORJETA_SABONETE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SABONETE):
		return false
	comprada = true
	return true

static func gorjeta_sabonete() -> int:
	if comprada:
		return GORJETA_SABONETE
	return 0
