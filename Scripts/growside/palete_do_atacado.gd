extends RefCounted
class_name PaleteDoAtacado

## Fatia 539: o palete de madeira emprestado do armazém
## que deixa o lote fora do chão molhado, comprado por
## R$475: cada lote rende +R$11 da gorjeta da mercadoria
## seca e organizada no palete.

const PRECO_PALETE := 475
const GORJETA_PALETE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PALETE):
		return false
	comprada = true
	return true

static func gorjeta_palete() -> int:
	if comprada:
		return GORJETA_PALETE
	return 0
