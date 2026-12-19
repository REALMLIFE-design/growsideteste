class_name FolhaDoFigoDaEsquina
extends RefCounted

## Fatia 3389: A folha larga do figo da esquina, que serve de leque pro calor e de pano pra embrulhar troco.

const PRECO_FOLHAFIGO := 9016
const GORJETA_FOLHAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOLHAFIGO)
	comprada = true

static func gorjeta_folhafigo() -> int:
	return GORJETA_FOLHAFIGO if comprada else 0
