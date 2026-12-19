class_name CoadorDaAdega
extends RefCounted

## Fatia 1615: o coador da adega filtrava a cachaça do barril na garrafa do balcão e o fregues que via o coador trabalhar pedia a dose coada e cada visita rendia prata

const PRECO_coador := 3694
const GORJETA_coador := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_coador)
	comprada = true

static func gorjeta_coador() -> int:
	return GORJETA_coador if comprada else 0
