class_name TigelaDaSopaDoBar
extends RefCounted

## Fatia 2958: a tigela da sopa do bar de ceramica grossa servia o caldo verde da noite e a visita que segurou a tigela da sopa com as duas maos esqueceu o frio da caminhada e cada visita rendia prata

const PRECO_TIGELASOPA := 7723
const GORJETA_TIGELASOPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TIGELASOPA)
	comprada = true

static func gorjeta_tigelasopa() -> int:
	return GORJETA_TIGELASOPA if comprada else 0
