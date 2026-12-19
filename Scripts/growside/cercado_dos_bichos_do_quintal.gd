class_name CercadoDosBichosDoQuintal
extends RefCounted

## Fatia 2351: cercado dos bichos segurava a cabritinha e cada visita rendia prata

const PRECO_CERCADOBIC := 5902
const GORJETA_CERCADOBIC := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CERCADOBIC)
	comprada = true

static func gorjeta_cercadobic() -> int:
	return GORJETA_CERCADOBIC if comprada else 0
