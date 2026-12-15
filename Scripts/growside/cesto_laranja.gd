extends RefCounted
class_name CestoDoLaranja

## Fatia 348: o cesto de vime que a vizinha deixou no balcão do
## bico do laranja, comprado no celular por R$220: a fruta vem
## sem amassar e cada bico rende a gorjeta da cesta cheia.

const PRECO_CESTO := 220
const GORJETA_POR_BICO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CESTO):
		return false
	comprada = true
	return true

static func gorjeta_cesta() -> int:
	if comprada:
		return GORJETA_POR_BICO
	return 0
