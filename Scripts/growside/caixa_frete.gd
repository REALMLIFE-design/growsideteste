extends RefCounted
class_name CaixaDoFrete

## Fatia 402: a caixa de papelão reforçada que o Levi amarra na
## garupa da moto, comprada no celular por R$250: encomenda chegando
## inteira rende a gorjeta da caixa firme a cada frete no prazo.

const PRECO_CAIXA := 250
const GORJETA_CAIXA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXA):
		return false
	comprada = true
	return true

static func gorjeta_caixa() -> int:
	if comprada:
		return GORJETA_CAIXA
	return 0
