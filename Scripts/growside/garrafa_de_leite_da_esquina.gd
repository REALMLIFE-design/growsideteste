class_name GarrafaDeLeiteDaEsquina
extends RefCounted

## Fatia 2679: a garrafa de leite da esquina deixada na soleira, hora marcada do leiteiro que nao se atrasava nunca

const PRECO_GARRALEITE := 6886
const GORJETA_GARRALEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRALEITE)
	comprada = true

static func gorjeta_garraleite() -> int:
	return GORJETA_GARRALEITE if comprada else 0
