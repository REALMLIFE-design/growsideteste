extends RefCounted
class_name CanudoDoSol

## Fatia 251: o canudo de gelar, comprado na Loja por R$230.
## Gelada vendida de dia rende mais: sol de meio-dia, sede dobra
## e o fregues paga o canudo sem reclamar — a gelada vendida no
## turno do dia soma +R$8.

const PRECO_CANUDO := 230
const GORJETA_DIA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANUDO):
		return false
	comprada = true
	return true

static func gorjeta_dia() -> int:
	if comprada and not TurnosDaCidade.noite:
		return GORJETA_DIA
	return 0
