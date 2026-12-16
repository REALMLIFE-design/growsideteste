extends RefCounted
class_name CantilDoRoçado

## Fatia 432: o cantil de alumínio pendurado na cerca do roçado,
## comprado no celular por R$255: cada cuidador da gangue bebe a
## aguinha gelada e rende +1 de brisa extra por ciclo de cuidado.

const PRECO_CANTIL := 255
const BRISA_POR_CICLO := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANTIL):
		return false
	comprada = true
	return true

static func brisa_cantil() -> int:
	if comprada:
		return BRISA_POR_CICLO
	return 0
