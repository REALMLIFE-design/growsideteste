extends RefCounted
class_name EstrelaDaSorte

## Fatia 704: cada visita rende +R$11
## a estrela que brilhava na hora de apostar

const PRECO_ESTRELA := 970
const GORJETA_ESTRELA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESTRELA):
		return false
	comprada = true
	return true

static func gorjeta_estrela() -> int:
	if comprada:
		return GORJETA_ESTRELA
	return 0
