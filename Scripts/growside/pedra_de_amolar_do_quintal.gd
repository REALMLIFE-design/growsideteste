class_name PedraDeAmolarDoQuintal
extends RefCounted

## Fatia 2631: a pedra de amolar do quintal, afiava faca de cozinha, machadinha de lenha e ate a foice do seu Ze

const PRECO_PEDRAAMOLAR := 6742
const GORJETA_PEDRAAMOLAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEDRAAMOLAR)
	comprada = true

static func gorjeta_pedraamolar() -> int:
	return GORJETA_PEDRAAMOLAR if comprada else 0
