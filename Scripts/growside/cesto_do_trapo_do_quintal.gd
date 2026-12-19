class_name CestoDoTrapoDoQuintal
extends RefCounted

## Fatia 3453: Cesto de trapos, o cesto de trapos no quintal guardava o pano de limpa e limpava a casa toda.

const PRECO_TRAPO := 9116
const GORJETA_TRAPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRAPO)
	comprada = true

static func gorjeta_trapo() -> int:
	return GORJETA_TRAPO if comprada else 0
