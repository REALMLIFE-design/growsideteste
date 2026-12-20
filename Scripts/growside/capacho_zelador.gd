extends RefCounted
class_name CapachoDoZelador

## Fatia 396: o capacho novo que o Levi bota na entrada antes da
## zelada, comprado no celular por R$240: entrada caprichada rende a
## gratidão do capacho a cada zelada aprovada.

const PRECO_CAPACHO := 240
const GRATIDAO_CAPACHO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAPACHO):
		return false
	comprada = true
	return true

static func gratidao_capacho() -> int:
	if comprada:
		return GRATIDAO_CAPACHO
	return 0
