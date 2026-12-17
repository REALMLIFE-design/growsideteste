extends RefCounted
class_name SuqueiraDaSede

## Fatia 763: cada visita rende +R$11
## a suqueira gelada que ficava na porta e todo mundo tomava um gole

const PRECO_SUQUEIRA := 1147
const GORJETA_SUQUEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SUQUEIRA):
		return false
	comprada = true
	return true

static func gorjeta_suqueira() -> int:
	if comprada:
		return GORJETA_SUQUEIRA
	return 0
