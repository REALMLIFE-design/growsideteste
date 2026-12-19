class_name QuadroDeRecadosDoPonto
extends RefCounted

## Fatia 3425: Quadro de recados, o quadro de recados no ponto guardava recado em recado e trazia vizinho de volta.

const PRECO_QUADRORECADOS := 9088
const GORJETA_QUADRORECADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUADRORECADOS)
	comprada = true

static func gorjeta_quadrorecados() -> int:
	return GORJETA_QUADRORECADOS if comprada else 0
