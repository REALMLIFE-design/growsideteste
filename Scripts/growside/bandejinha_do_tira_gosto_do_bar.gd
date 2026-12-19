class_name BandejinhaDoTiraGostoDoBar
extends RefCounted

## Fatia 3113: a bandejinha do tira gosto do bar de lata furada circulou a mesa da rodada com o petisco da casa e a visita que serviu a bandejinha do tira gosto ganhou o brinde do dono e cada visita rendia prata

const PRECO_BANDEJINHATIRAGOSTO := 8188
const GORJETA_BANDEJINHATIRAGOSTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJINHATIRAGOSTO)
	comprada = true

static func gorjeta_bandejinhatiragosto() -> int:
	return GORJETA_BANDEJINHATIRAGOSTO if comprada else 0
