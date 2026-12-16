extends RefCounted
class_name AirbagDoSeguro

## Fatia 742: cada visita rende +R$11
## o airbag que abria na hora certa e salvava a corrida

const PRECO_AIRBAG := 1084
const GORJETA_AIRBAG := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_AIRBAG):
		return false
	comprada = true
	return true

static func gorjeta_airbag() -> int:
	if comprada:
		return GORJETA_AIRBAG
	return 0
