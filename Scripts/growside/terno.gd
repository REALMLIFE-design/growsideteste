extends RefCounted
class_name TernoDoNino

## Fatia 149: o terno do Levi, comprado na Loja por R$320: azul-marinho,
## passando no armario da dona da lavanderia. Marcar respeito no baile
## com o terno no corpo paga 2 de respeito em vez de 1 — o Comendador
## nota quem chega arrumado, e a palavra corre mais longe.

const PRECO_TERNO := 320
const RESPEITO_COM_TERNO := 2

static var no_corpo := false

static func comprar() -> bool:
	if no_corpo:
		return false
	if not Grana.gastar(PRECO_TERNO):
		return false
	no_corpo = true
	return true

static func fator_respeito() -> int:
	if no_corpo:
		return RESPEITO_COM_TERNO
	return 1
