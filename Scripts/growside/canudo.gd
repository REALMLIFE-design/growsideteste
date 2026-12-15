extends RefCounted
class_name CanudoDoSalgado

## Fatia 197: o canudo do salgado, comprado na Loja por R$170: o
## canudinho de refrigerante que o cara do salgado dá de brinde —
## junto com o lanche da galera, o mutirão da faxina lava 55 de
## Calor em vez de 45. Gelo no canudo, muro limpo em dobro.

const PRECO_CANUDO := 170
const CALOR_EXTRA := 10.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANUDO):
		return false
	comprada = true
	return true

static func calor_extra() -> float:
	if comprada:
		return CALOR_EXTRA
	return 0.0
