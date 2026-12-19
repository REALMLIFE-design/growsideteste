class_name ToalhaDeRetalhoDoBar
extends RefCounted

## Fatia 1998: a toalha de retalho do bar cobria a mesa do domingo com o remendo colorido da costureira e a turma que almoçou sobre a toalha de retalho do bar fez a festa do almoço em casa e cada visita rendia prata

const PRECO_TOALHARETALHO := 4843
const GORJETA_TOALHARETALHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHARETALHO)
	comprada = true

static func gorjeta_toalharetalho() -> int:
	return GORJETA_TOALHARETALHO if comprada else 0
