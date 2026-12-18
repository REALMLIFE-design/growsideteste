class_name ParquinhoDaEsquina
extends RefCounted

## Fatia 1349: o parquinho de balanço na calçada da esquina era a alegria da meninada e a visita que empurrava o balanço ganhava o coração da vila inteira e cada visita rendia prata

const PRECO_PARQUINHO := 2896
const GORJETA_PARQUINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PARQUINHO)
	comprada = true

static func gorjeta_parquinho() -> int:
	return GORJETA_PARQUINHO if comprada else 0
