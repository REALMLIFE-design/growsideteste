extends RefCounted
class_name BalaioDaColheita

## Fatia 297: o balaio de vime que o Nino forra com pano de saco,
## comprado no celular por R$240: a colheita do quintal sai inteira
## no balaio e vale +R$25 a mais na banca da feira.

const PRECO_BALAIO := 240
const BONUS_POR_COLHEITA := 25

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALAIO):
		return false
	comprada = true
	return true

static func bonus_colheita() -> int:
	if comprada:
		return BONUS_POR_COLHEITA
	return 0
