class_name ColherDoTiraGostoDoBar
extends RefCounted

## Fatia 3133: a colher do tira gosto do bar de cabo curto virou o petisco da tigela sem desperdicio e a visita que serviu com a colher do tira gosto dividiu o pinico com a mesa inteira e cada visita rendia prata

const PRECO_COLHERTIRAGOSTO := 8248
const GORJETA_COLHERTIRAGOSTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLHERTIRAGOSTO)
	comprada = true

static func gorjeta_colhertiragosto() -> int:
	return GORJETA_COLHERTIRAGOSTO if comprada else 0
