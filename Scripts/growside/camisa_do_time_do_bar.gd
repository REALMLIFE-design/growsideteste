class_name CamisaDoTimeDoBar
extends RefCounted

## Fatia 2293: camisa do time pendurada com orgulho e cada visita rendia prata

const PRECO_CAMISA := 5728
const GORJETA_CAMISA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMISA)
	comprada = true

static func gorjeta_camisa() -> int:
	return GORJETA_CAMISA if comprada else 0
