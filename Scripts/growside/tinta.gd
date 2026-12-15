extends RefCounted
class_name TintaDoLetreiro

## Fatia 182: a tinta branca do letreiro, comprada na Loja por R$240:
## o pincel e a lata que o Nino usa pra refrescar o cartaz do set —
## com o nome pintado de novo, o fama do cartaz rende 30% a mais de
## venda em vez de 15%. Letreiro limpo, fregues confia.

const PRECO_TINTA := 240
const FATOR_TINTA := 1.15

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TINTA):
		return false
	comprada = true
	return true

static func fator_extra() -> float:
	if comprada:
		return FATOR_TINTA
	return 1.0
