extends RefCounted
class_name GavetaDaBanca

## Fatia 304: a gavetinha com moeda trocada que o Nino enfia na
## banca do ponto, comprada no celular por R$260: cada venda da rua
## deixa +R$11 de troco que o fregues nem pede de volta.

const PRECO_GAVETA := 260
const TROCO_POR_VENDA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GAVETA):
		return false
	comprada = true
	return true

static func troco_venda() -> int:
	if comprada:
		return TROCO_POR_VENDA
	return 0
