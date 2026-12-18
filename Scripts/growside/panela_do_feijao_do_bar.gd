class_name PanelaDoFeijaoDoBar
extends RefCounted

## Fatia 2888: a panela do feijao do bar de pressao velha apitava no fogão do fundo a meio dia em ponto e a visita que pedia o feijao da panela levava a couve refogada junto e cada visita rendia prata

const PRECO_PANELAFEIJAO := 7513
const GORJETA_PANELAFEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANELAFEIJAO)
	comprada = true

static func gorjeta_panelafeijao() -> int:
	return GORJETA_PANELAFEIJAO if comprada else 0
