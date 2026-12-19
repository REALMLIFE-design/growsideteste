class_name CanteiroDeCactoDaEsquina
extends RefCounted

## Fatia 1474: o canteiro de cacto na esquina sobrevivia à seca e a visita que olhava o canto florido do cacto dizia que até espinho dá flor na vila e cada visita rendia prata

const PRECO_canteirocacto := 3271
const GORJETA_canteirocacto := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteirocacto)
	comprada = true

static func gorjeta_canteirocacto() -> int:
	return GORJETA_canteirocacto if comprada else 0
