class_name DosadorDoBar
extends RefCounted

## Fatia 2288: dosador do bar que media a dose certa e cada visita rendia prata

const PRECO_DOSADOR := 5713
const GORJETA_DOSADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOSADOR)
	comprada = true

static func gorjeta_dosador() -> int:
	return GORJETA_DOSADOR if comprada else 0
