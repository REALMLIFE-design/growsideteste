extends RefCounted
class_name EsteiraDoCaixa

## Fatia 339: a esteira do caixa do Mercado da Brisa, comprada no
## celular por R$260: semente escaneada na esteira rende o troquinho
## do bip e o troco volta junto com a compra.

const PRECO_ESTEIRA := 260
const TROCO_POR_SEMENTE := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESTEIRA):
		return false
	comprada = true
	return true

static func troquinho() -> int:
	if comprada:
		return TROCO_POR_SEMENTE
	return 0
