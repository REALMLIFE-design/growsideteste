extends RefCounted
class_name TorneiraDaLavagem

## Fatia 382: a torneira de água forte que o Nino prende no tanque
## de lavagem, comprada no celular por R$260: o enxágue fica rápido
## e cada lavagem rende a gorjeta da água forte.

const PRECO_TORNEIRA := 260
const GORJETA_AGUA_FORTE := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TORNEIRA):
		return false
	comprada = true
	return true

static func agua_forte() -> int:
	if comprada:
		return GORJETA_AGUA_FORTE
	return 0
