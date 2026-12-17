extends RefCounted
class_name CasquinhaDoBar

## Fatia 543: a casquinha crocante do petisco do bar,
## comprada por R$487: cada rodada rende +R$11
## da gorjeta de quem croque antes do primeiro gole.

const PRECO_CASQUINHA := 487
const GORJETA_CASQUINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CASQUINHA):
		return false
	comprada = true
	return true

static func gorjeta_casquinha() -> int:
	if comprada:
		return GORJETA_CASQUINHA
	return 0
