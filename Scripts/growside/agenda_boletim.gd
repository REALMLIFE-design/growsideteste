extends RefCounted
class_name AgendaDoBoletim

## Fatia 751: cada visita rende +R$11
## a agenda que anotava quem devia e quando voltava

const PRECO_AGENDA := 1111
const GORJETA_AGENDA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_AGENDA):
		return false
	comprada = true
	return true

static func gorjeta_agenda() -> int:
	if comprada:
		return GORJETA_AGENDA
	return 0
