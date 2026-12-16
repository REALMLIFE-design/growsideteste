extends RefCounted
class_name PaleteDoArmazem

## Fatia 471: o palete de madeira que segura o lote no
## armazém do atacado, comprado por R$291: cada lote
## vendido em cima do palete rende +R$11 do pé firme.

const PRECO_PALETE := 291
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
