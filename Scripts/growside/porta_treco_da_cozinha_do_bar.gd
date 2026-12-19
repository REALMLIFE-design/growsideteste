class_name PortaTrecoDaCozinhaDoBar
extends RefCounted

## Fatia 1423: o porta-treco atrás da cozinha do bar guardava o abridor, o ralador e o palito da rodada e a visita que pedia qualquer treco ouvia o dono achar no escuro de olho fechado e cada visita rendia prata

const PRECO_PORTATRECO := 3118
const GORJETA_PORTATRECO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTATRECO)
	comprada = true

static func gorjeta_portatreco() -> int:
	return GORJETA_PORTATRECO if comprada else 0
