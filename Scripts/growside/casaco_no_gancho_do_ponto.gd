class_name CasacoNoGanchoDoPonto
extends RefCounted

## Fatia 2322: casaco no gancho segurava a jaqueta e cada visita rendia prata

const PRECO_CASACOGAN := 5815
const GORJETA_CASACOGAN := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASACOGAN)
	comprada = true

static func gorjeta_casacogan() -> int:
	return GORJETA_CASACOGAN if comprada else 0
