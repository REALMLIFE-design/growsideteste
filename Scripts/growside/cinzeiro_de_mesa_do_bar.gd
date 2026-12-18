class_name CinzeiroDeMesaDoBar
extends RefCounted

## Fatia 2413: O cinzeiro de vidro grosso que virou porta-copos de cafe quando a lei mudou, mas ninguem tem coragem de jogar fora.

const PRECO_cinzeiro := 6088
const GORJETA_cinzeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cinzeiro)
	comprada = true

static func gorjeta_cinzeiro() -> int:
	return GORJETA_cinzeiro if comprada else 0
