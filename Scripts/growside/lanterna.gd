extends RefCounted
class_name LanternaDaBicicleta

## Fatia 193: a lanterna da bicicleta, comprada na Loja por R$210:
## a lanterna de pisca que o menino da feira vende no sinal — junto
## com a capa de chuva, a entrega fria paga R$10 a mais. Entregando
## de noite ou de chuva, quem acende a luz chega inteiro.

const PRECO_LANTERNA := 210
const GORJETA_EXTRA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LANTERNA):
		return false
	comprada = true
	return true

static func gorjeta_extra() -> int:
	if comprada:
		return GORJETA_EXTRA
	return 0
