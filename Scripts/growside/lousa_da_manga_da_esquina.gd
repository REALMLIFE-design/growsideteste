class_name LousaDaMangaDaEsquina
extends RefCounted

## Fatia 3014: a lousa da manga da esquina de giz branco anotava o preço da duzia do dia e a visita que regateou na lousa da manga ganhou a manga passada de brinde e cada visita rendia prata

const PRECO_LOUSAMANGA := 7891
const GORJETA_LOUSAMANGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUSAMANGA)
	comprada = true

static func gorjeta_lousamanga() -> int:
	return GORJETA_LOUSAMANGA if comprada else 0
