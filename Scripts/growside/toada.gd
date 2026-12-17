extends RefCounted
class_name ToadaDoBloco

## Fatia 168: a toada do bloco, comprada na Loja por R$240: o
## repertório de samba-enredo anotado à mão pelo mestre do bloco —
## com o radinho no respiro da boca, a fila de pagode canta junto:
## a demanda volta 3x mais rapido — 0.06 por respiro em vez de 0.04.

const PRECO_TOADA := 240
const RECUPERO_EXTRA := 0.02

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TOADA):
		return false
	comprada = true
	return true

static func recupero_extra() -> float:
	if comprada:
		return RECUPERO_EXTRA
	return 0.0
