extends RefCounted
class_name PortaCoposDaSede

## Fatia 542: os porta-copos de cortica da sede,
## comprados por R$484: cada rodada rende +R$11
## da gorjeta do copo que nunca marca a mesa.

const PRECO_PORTA_COPOS := 484
const GORJETA_PORTA_COPOS := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PORTA_COPOS):
		return false
	comprada = true
	return true

static func gorjeta_porta_copos() -> int:
	if comprada:
		return GORJETA_PORTA_COPOS
	return 0
