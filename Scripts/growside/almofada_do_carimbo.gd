extends RefCounted
class_name AlmofadaDoCarimbo

## Fatia 521: a almofada de tinta azul que reanima o carimbo
## velho do balcão, comprada por R$421: cada fiado coberto com
## o carimbo bem tintado rende +R$11 da gorjeta do visto azul.

const PRECO_ALMOFADA := 421
const GORJETA_CARIMBO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ALMOFADA):
		return false
	comprada = true
	return true

static func gorjeta_carimbo() -> int:
	if comprada:
		return GORJETA_CARIMBO
	return 0
