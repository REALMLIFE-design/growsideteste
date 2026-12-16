extends RefCounted
class_name GavetaDoTroco

## Fatia 474: a gavetinha de madeira que o Dede empilha
## embaixo do caixa do mercado, comprada por R$306: cada
## compra de semente com o troco empilhado rende +R$10 da pilha certinha.

const PRECO_GAVETA := 306
const GORJETA_GAVETA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GAVETA):
		return false
	comprada = true
	return true

static func gorjeta_gaveta() -> int:
	if comprada:
		return GORJETA_GAVETA
	return 0
