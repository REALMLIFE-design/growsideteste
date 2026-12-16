extends RefCounted
class_name BujaoDoOleo

## Fatia 885: cada visita rende +R$11
## o bujao vazio que servia de banco na oficina e guardava o troco

const PRECO_BUJAO := 1513
const GORJETA_BUJAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BUJAO):
		return false
	comprada = true
	return true

static func gorjeta_bujao() -> int:
	if comprada:
		return GORJETA_BUJAO
	return 0
