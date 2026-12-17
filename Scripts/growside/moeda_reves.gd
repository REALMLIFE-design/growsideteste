extends RefCounted
class_name MoedaDoReves

## Fatia 462: a moeda gasta de tanto rodar na mesa do
## dobra ou nada, comprada por R$246: quando dá coroa,
## o reverso gasto rende +R$11 de consolo pra carteira.

const PRECO_MOEDA := 246
const CONSOLO_REVES := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MOEDA):
		return false
	comprada = true
	return true

static func consolo_reves() -> int:
	if comprada:
		return CONSOLO_REVES
	return 0
