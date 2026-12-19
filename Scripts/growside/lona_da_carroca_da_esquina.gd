class_name LonaDaCarrocaDaEsquina
extends RefCounted

## Fatia 2799: a lona da carroca da esquina cobria a carga da chuva do meio dia e a visita que ajudava a esticar a lona da carroca levava o causo da estrada de terra e cada visita rendia prata

const PRECO_LONA := 7246
const GORJETA_LONA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LONA)
	comprada = true

static func gorjeta_lona() -> int:
	return GORJETA_LONA if comprada else 0
