class_name CordinhaDoDoseDoAdego
extends RefCounted

## Fatia 3065: a cordinha do dose do adego pendurava o aviso da dose do dia no gargalo do barril e a visita que leu a cordinha do dose pediu a dose certa sem errar o preço e cada visita rendia prata

const PRECO_CORDINHADOSE := 8044
const GORJETA_CORDINHADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDINHADOSE)
	comprada = true

static func gorjeta_cordinhadose() -> int:
	return GORJETA_CORDINHADOSE if comprada else 0
