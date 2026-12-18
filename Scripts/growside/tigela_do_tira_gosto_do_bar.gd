class_name TigelaDoTiraGostoDoBar
extends RefCounted

## Fatia 3118: a tigela do tira gosto do bar de louco rachado guardou o petisco salgado da rodada no meio da mesa e a visita que escondeu a tigela do tira gosto guardou a fartura da casa e cada visita rendia prata

const PRECO_TIGELATIRAGOSTO := 8203
const GORJETA_TIGELATIRAGOSTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TIGELATIRAGOSTO)
	comprada = true

static func gorjeta_tigelatiragosto() -> int:
	return GORJETA_TIGELATIRAGOSTO if comprada else 0
