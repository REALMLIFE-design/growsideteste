class_name GanchoDoOleoDoBar
extends RefCounted

## Fatia 3468: Gancho do oleo, o gancho do oleo no bar pendurava a garrafa na altura certa e evitava derramar.

const PRECO_GANCHOLEO := 9131
const GORJETA_GANCHOLEO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GANCHOLEO)
	comprada = true

static func gorjeta_gancholeo() -> int:
	return GORJETA_GANCHOLEO if comprada else 0
