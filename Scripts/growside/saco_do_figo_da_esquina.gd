class_name SacoDoFigoDaEsquina
extends RefCounted

## Fatia 3264: saco de estopa que protege o figo do sol da tarde

const PRECO_SACOFIGO := 8641
const GORJETA_SACOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOFIGO)
	comprada = true

static func gorjeta_sacofigo() -> int:
	return GORJETA_SACOFIGO if comprada else 0
