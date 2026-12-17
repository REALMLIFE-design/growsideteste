extends RefCounted
class_name RedinhaDaFruta

## Fatia 354: as redinhas de cebola reaproveitadas que a feirante
## doou pro bico do laranja, compradas no celular por R$210: a fruta
## vai em porção de dez e cada bico rende o gorjeta da porção pronta.

const PRECO_REDINHA := 210
const GORJETA_POR_BICO := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_REDINHA):
		return false
	comprada = true
	return true

static func porcao_pronta() -> int:
	if comprada:
		return GORJETA_POR_BICO
	return 0
