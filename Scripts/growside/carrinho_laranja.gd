extends RefCounted
class_name CarrinhoDoLaranja

## Carrinho do laranja: R$220 na Loja do celular. O carrinho de
## pipoca reformado: carregando as encomendas no bico de laranja,
## cada corrida feita rende +R$14 de frete por cima do pagamento.

const PRECO_CARRINHO := 220
const FRETE_POR_BICO := 14

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARRINHO):
		return false
	comprada = true
	return true

static func frete() -> int:
	if comprada:
		return FRETE_POR_BICO
	return 0
