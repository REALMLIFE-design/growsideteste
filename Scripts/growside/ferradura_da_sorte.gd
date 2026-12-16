extends RefCounted
class_name FerraduraDaSorte

## Fatia 574: a ferradura de ferro usada que
## fica pendurada na porta de boca pra baixo,
## comprada por R$580: cada rodada rende +R$11
## do consolo do azar que escorregou pela
## fresta e não entrou.

const PRECO_FERRADURA := 580
const GORJETA_FERRADURA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FERRADURA):
		return false
	comprada = true
	return true

static func gorjeta_ferradura() -> int:
	if comprada:
		return GORJETA_FERRADURA
	return 0
