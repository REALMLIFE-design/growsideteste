extends RefCounted
class_name ViseiraDoMenino

## Fatia 206: a viseira do menino, comprada na Loja por R$260: a
## viseira espelhada que o menino da encomenda usa pra passar
## despercebido na rua — com o Calor alto, a blitz pega o menino em
## 30% das vezes em vez de 40%. Cara coberta, corre limpo.

const PRECO_VISEIRA := 260
const REDUCAO_BLITZ := 0.1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VISEIRA):
		return false
	comprada = true
	return true

static func reducao_blitz() -> float:
	if comprada:
		return REDUCAO_BLITZ
	return 0.0
