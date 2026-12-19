class_name ToalhaVermelhaDoBar
extends RefCounted

## Fatia 1258: a toalha vermelha xadrez no balcão do bar dava cara de casa pro boteco e a visita sentava como se fosse na mesa da mãe e cada visita rendia prata e cada visita rendia prata

const PRECO_TOALHA := 2623
const GORJETA_TOALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHA)
	comprada = true

static func gorjeta_toalha() -> int:
	return GORJETA_TOALHA if comprada else 0
