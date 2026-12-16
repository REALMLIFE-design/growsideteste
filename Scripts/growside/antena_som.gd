extends RefCounted
class_name AntenaDoSom

## Fatia 467: a antena de rosca nova que o instalador
## deixa no teto do carro com som, comprada por R$271:
## cada instalação do som rende +R$11 da antena firme.

const PRECO_ANTENA := 271
const GORJETA_ANTENA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ANTENA):
		return false
	comprada = true
	return true

static func gorjeta_antena() -> int:
	if comprada:
		return GORJETA_ANTENA
	return 0
