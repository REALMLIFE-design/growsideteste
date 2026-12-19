class_name CestoDeRoupasDoQuintal
extends RefCounted

## Fatia 3595: Cesto de Roupas do Quintal, O cesto de roupas do quintal guardava as pecas lavadas pela dona de casa..

const PRECO_ROUPAS := 9258
const GORJETA_ROUPAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROUPAS)
	comprada = true

static func gorjeta_roupas() -> int:
	return GORJETA_ROUPAS if comprada else 0
