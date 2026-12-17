extends RefCounted
class_name GrampeadorDaMesa

## Fatia 538: o grampeador de mesa que fecha o contrato
## em cima da hora, comprado por R$472: cada acordo fechado
## rende +R$11 da gorjeta da papelada assinada e grampeada.

const PRECO_GRAMPEADOR := 472
const GORJETA_GRAMPEADOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GRAMPEADOR):
		return false
	comprada = true
	return true

static func gorjeta_grampeador() -> int:
	if comprada:
		return GORJETA_GRAMPEADOR
	return 0
