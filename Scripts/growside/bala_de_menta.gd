extends RefCounted
class_name BalaDeMenta

## Fatia 477: a bala de menta que o Levi distribui na esquina,
## comprada por R$313: cada venda tremida com a bala na mão
## rende +R$10 do pedido de desculpas fresquinho.

const PRECO_BALA := 313
const GORJETA_BALA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALA):
		return false
	comprada = true
	return true

static func menta_fresca() -> int:
	if comprada:
		return GORJETA_BALA
	return 0
