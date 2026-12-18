class_name CumbucaDoTiraGostoDoBar
extends RefCounted

## Fatia 3138: a cumbuca do tira gosto do bar de cabaça escura era a concha do petisco da rodada da noite e a visita que encheu a cumbuca do tira gosto serviu a mesa vizinha de graça e cada visita rendia prata

const PRECO_CUMBUCATIRAGOSTO := 8263
const GORJETA_CUMBUCATIRAGOSTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUMBUCATIRAGOSTO)
	comprada = true

static func gorjeta_cumbucatiragosto() -> int:
	return GORJETA_CUMBUCATIRAGOSTO if comprada else 0
