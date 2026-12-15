extends RefCounted
class_name CafeDaGarrafa

## Fatia 331: o café quentinho na garrafa térmica que o Nino passa
## de mão em mão quando um acontecimento da quebrada acaba, comprado
## no celular por R$230: todo evento que encerra deixa o troco do
## café no bolso.

const PRECO_GARRAFA_CAFE := 230
const TROCO_POR_EVENTO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GARRAFA_CAFE):
		return false
	comprada = true
	return true

static func gorjeta_evento() -> int:
	if comprada:
		return TROCO_POR_EVENTO
	return 0
