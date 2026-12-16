extends RefCounted
class_name SacaRolhasDaAdega

## Fatia 700: cada visita rende +R$11
## o saca-rolhas que abria a garrafa sem quebrar a festa

const PRECO_SACAROLHAS := 958
const GORJETA_SACAROLHAS := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SACAROLHAS):
		return false
	comprada = true
	return true

static func gorjeta_sacarolhas() -> int:
	if comprada:
		return GORJETA_SACAROLHAS
	return 0
