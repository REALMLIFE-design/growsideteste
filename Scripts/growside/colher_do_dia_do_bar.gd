class_name ColherDoDiaDoBar
extends RefCounted

## Fatia 3168: colher do cozido que muda de dono todo dia

const PRECO_COLHERDIA := 8353
const GORJETA_COLHERDIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLHERDIA)
	comprada = true

static func gorjeta_colherdia() -> int:
	return GORJETA_COLHERDIA if comprada else 0
