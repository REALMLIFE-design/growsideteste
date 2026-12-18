class_name ColherDoFeijaoDoBar
extends RefCounted

## Fatia 3053: a colher do feijao do bar de cabo torto media a concha certa da casa e a visita que serviu com a colher do feijao ganhou a borda cheia sem transbordar e cada visita rendia prata

const PRECO_COLHERFEIJAO := 8008
const GORJETA_COLHERFEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLHERFEIJAO)
	comprada = true

static func gorjeta_colherfeijao() -> int:
	return GORJETA_COLHERFEIJAO if comprada else 0
