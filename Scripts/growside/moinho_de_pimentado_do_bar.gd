class_name MoinhoDePimentadoDoBar
extends RefCounted

## Fatia 3882: Moinho de Pimentado do Bar, A especiaria era moida para os pratos do bar..

const PRECO_PIMENTADO := 9545
const GORJETA_PIMENTADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIMENTADO)
	comprada = true

static func gorjeta_pimentado() -> int:
	return GORJETA_PIMENTADO if comprada else 0
