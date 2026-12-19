class_name GradilDaEsquina
extends RefCounted

## Fatia 2424: O gradil de ferro fundido da antiga vila, com balaustres em ponta de laca, que a vizinhanca adota e pinta toda vespa de verao.

const PRECO_gradil := 6121
const GORJETA_gradil := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gradil)
	comprada = true

static func gorjeta_gradil() -> int:
	return GORJETA_gradil if comprada else 0
