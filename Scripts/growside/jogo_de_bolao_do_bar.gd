class_name JogoDeBolaoDoBar
extends RefCounted

## Fatia 2243: jogo de bolao que lotava o fundo do bar e cada visita rendia prata

const PRECO_JOGOBOLAO := 5578
const GORJETA_JOGOBOLAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JOGOBOLAO)
	comprada = true

static func gorjeta_jogobolao() -> int:
	return GORJETA_JOGOBOLAO if comprada else 0
