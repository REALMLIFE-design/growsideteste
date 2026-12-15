extends RefCounted
class_name BalancaDoBaile

## Fatia 323: a balanca emprestada do mercadao que o Nino apoia no
## balcao do baile, comprada no celular por R$250: cada venda aprovada
## rende o troco honesto que a galera deixa pela pesagem certa.

const PRECO_BALANCA := 250
const TROCO_POR_VENDA := 13

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALANCA):
		return false
	comprada = true
	return true

static func troco_honesto() -> int:
	if comprada:
		return TROCO_POR_VENDA
	return 0
