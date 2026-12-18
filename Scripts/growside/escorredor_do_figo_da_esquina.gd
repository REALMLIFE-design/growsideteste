class_name EscorredorDoFigoDaEsquina
extends RefCounted

## Fatia 3259: escorredor de lata onde o figo da manhã perde a água

const PRECO_ESCORREDORFIGO := 8626
const GORJETA_ESCORREDORFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCORREDORFIGO)
	comprada = true

static func gorjeta_escorredorfigo() -> int:
	return GORJETA_ESCORREDORFIGO if comprada else 0
