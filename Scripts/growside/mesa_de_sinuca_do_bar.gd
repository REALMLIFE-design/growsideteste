class_name MesaDeSinucaDoBar
extends RefCounted

## Fatia 1443: a mesa de sinuca no salão do bar sediava o campeonato da vila e a visita que encaçapava a oito pagava a rodada inteira da mesa e cada visita rendia prata

const PRECO_sinuca := 3178
const GORJETA_sinuca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sinuca)
	comprada = true

static func gorjeta_sinuca() -> int:
	return GORJETA_sinuca if comprada else 0
