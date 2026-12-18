class_name TaleigaDoFigoDaEsquina
extends RefCounted

## Fatia 3329: A taleiga de lata onde os figos molhados escorrem antes de ir pra banca da esquina.

const PRECO_TALEIGAFIGO := 8836
const GORJETA_TALEIGAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TALEIGAFIGO)
	comprada = true

static func gorjeta_taleigafigo() -> int:
	return GORJETA_TALEIGAFIGO if comprada else 0
