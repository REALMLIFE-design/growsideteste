extends RefCounted
class_name PetiscoDaCasa

## Fatia 350: a tábua de petisco da casa que a Dona Creusa
## montou no balcão do bar, comprada no celular por R$250: quem
## compra o óleo cai na resenha e rende o gorjeta do petisco.

const PRECO_PETISCO := 250
const GORJETA_POR_VENDA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PETISCO):
		return false
	comprada = true
	return true

static func porcao_casa() -> int:
	if comprada:
		return GORJETA_POR_VENDA
	return 0
