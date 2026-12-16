extends RefCounted
class_name CoadorDoOleo

## Fatia 611: o coador de malha fina que
## deixa o oleo listo pra voltar ao motor, comprado
## por R$691: cada revisao rende +R$11
## da troca que ninguem
## percebe que foi feita.

const PRECO_COADOR := 691
const GORJETA_COADOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COADOR):
		return false
	comprada = true
	return true

static func gorjeta_coador() -> int:
	if comprada:
		return GORJETA_COADOR
	return 0
