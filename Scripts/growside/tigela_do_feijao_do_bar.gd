class_name TigelaDoFeijaoDoBar
extends RefCounted

## Fatia 3048: a tigela do feijao do bar de barro escuro era a segunda da rodada do feijão e a visita que escondeu a tigela do feijao do bar garantiu o entulho grosso da tarde e cada visita rendia prata

const PRECO_TIGELAFEIJAO := 7993
const GORJETA_TIGELAFEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TIGELAFEIJAO)
	comprada = true

static func gorjeta_tigelafeijao() -> int:
	return GORJETA_TIGELAFEIJAO if comprada else 0
