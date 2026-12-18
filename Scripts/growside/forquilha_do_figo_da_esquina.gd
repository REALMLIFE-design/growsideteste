class_name ForquilhaDoFigoDaEsquina
extends RefCounted

## Fatia 3274: forquilha de bambu que segura o toldo do balcão do figo

const PRECO_FORQUILHAFIGO := 8671
const GORJETA_FORQUILHAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHAFIGO)
	comprada = true

static func gorjeta_forquinhafigo() -> int:
	return GORJETA_FORQUILHAFIGO if comprada else 0
