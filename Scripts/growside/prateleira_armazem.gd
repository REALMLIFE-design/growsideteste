extends RefCounted
class_name PrateleiraDoArmazem

## Fatia 227: a prateleira de aço que o Levi arma no fundo do
## armazém, comprada na Loja por R$240: lote arrumado em prateleira
## impressiona o grande cliente — cada lote vendido no atacado paga
## +R$25 de gorjeta de prateleira.

const PRECO_PRATELEIRA := 240
const LOTE_EXTRA := 25

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PRATELEIRA):
		return false
	comprada = true
	return true

static func lote_extra() -> int:
	if comprada:
		return LOTE_EXTRA
	return 0
