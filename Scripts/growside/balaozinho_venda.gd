extends RefCounted
class_name BalaozinhoDaVenda

## Fatia 409: o balãozinho colorido que o Levi dá de brinde na venda
## fechada da esquina, comprado no celular por R$230: cliente saindo
## com balão rende a alegria do balão a cada venda aprovada.

const PRECO_BALAO := 230
const ALEGRIA_BALAO := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALAO):
		return false
	comprada = true
	return true

static func alegria_balao() -> int:
	if comprada:
		return ALEGRIA_BALAO
	return 0
