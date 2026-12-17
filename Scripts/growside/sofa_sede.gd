extends RefCounted
class_name SofaDaSede

## Fatia 459: o sofá de segunda mão comprado pra sede,
## por R$231: cada minuto de renda coletada na sede deixa
## +R$10 no cofinho escondido entre os encostos.

const PRECO_SOFA := 231
const COFINHO_SOFA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SOFA):
		return false
	comprada = true
	return true

static func cofinho_sofa() -> int:
	if comprada:
		return COFINHO_SOFA
	return 0
