class_name CestariaDoPaoDaEsquina
extends RefCounted

## Fatia 3486: Cestaria de pao, a cestaria de pao na esquina vendia pao quentinho e chamava fila na banca.

const PRECO_CESTARIA := 9149
const GORJETA_CESTARIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTARIA)
	comprada = true

static func gorjeta_cestaria() -> int:
	return GORJETA_CESTARIA if comprada else 0
