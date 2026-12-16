extends RefCounted
class_name EditalDoBoletim

## Fatia 830: cada visita rende +R$11
## o edital datilografado que o sindico fixava no meio do boletim

const PRECO_EDITAL := 1348
const GORJETA_EDITAL := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_EDITAL):
		return false
	comprada = true
	return true

static func gorjeta_edital() -> int:
	if comprada:
		return GORJETA_EDITAL
	return 0
