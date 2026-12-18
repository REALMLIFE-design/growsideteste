class_name JirauDoFigoDaEsquina
extends RefCounted

## Fatia 3349: O jirau de ripas da esquina, erguendo a banca do figo pra fregues nao se abaixar demais.

const PRECO_JIRAUFIGO := 8896
const GORJETA_JIRAUFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JIRAUFIGO)
	comprada = true

static func gorjeta_jiraufigo() -> int:
	return GORJETA_JIRAUFIGO if comprada else 0
