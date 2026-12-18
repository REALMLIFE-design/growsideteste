class_name ArvoreDaEsquina
extends RefCounted

## Fatia 2644: a arvore da esquina, sombra de toda a vila, banco de rodizio natural e ponto marcado de encontro

const PRECO_ARVORE := 6781
const GORJETA_ARVORE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARVORE)
	comprada = true

static func gorjeta_arvore() -> int:
	return GORJETA_ARVORE if comprada else 0
