extends RefCounted
class_name CisternaDoQuintal

## Fatia 658: cada visita rende +R$11
## a cisterna que guardava agua pra seca

const PRECO_CISTERNA := 832
const GORJETA_CISTERNA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CISTERNA):
		return false
	comprada = true
	return true

static func gorjeta_cisterna() -> int:
	if comprada:
		return GORJETA_CISTERNA
	return 0
