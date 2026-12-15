extends RefCounted
class_name AntenaNovinha

## Antena novinha: R$260 na Loja do celular. A antena velha da FM
## pirata atravessava so duas ruas. Com a antena novinha de cano
## de aluminio, o sinal pega na cidade inteira — cada propaganda
## rende +1 de reputacao a mais na Clientela.

const PRECO_ANTENA := 260
const REPUTACAO_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ANTENA):
		return false
	comprada = true
	return true

static func reputacao_extra() -> int:
	if comprada:
		return REPUTACAO_EXTRA
	return 0
