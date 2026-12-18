class_name CumbucaDoFeijaoDoBar
extends RefCounted

## Fatia 3078: a cumbuca do feijao do bar de cabaça lisa era a medida da concha da casa e a visita que serviu na cumbuca do feijao recebeu o caldo grosso da receita certa e cada visita rendia prata

const PRECO_CUMBUCAFEIJAO := 8083
const GORJETA_CUMBUCAFEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUCAFEIJAO)
	comprada = true

static func gorjeta_cumbucafeijao() -> int:
	return GORJETA_CUMBUCAFEIJAO if comprada else 0
