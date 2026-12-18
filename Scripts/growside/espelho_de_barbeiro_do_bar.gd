class_name EspelhoDeBarbeiroDoBar
extends RefCounted

## Fatia 2478: O espelho de barbeiro no canto do bar, que ja serviu de barbearia de fim de semana e hoje so reflete quem conta caso.

const PRECO_espbarbeiro := 6283
const GORJETA_espbarbeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_espbarbeiro)
	comprada = true

static func gorjeta_espbarbeiro() -> int:
	return GORJETA_espbarbeiro if comprada else 0
