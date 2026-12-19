class_name CanteiroDePimentaDaEsquina
extends RefCounted

## Fatia 1904: o canteiro de pimenta da esquina esquentava o meio-fio da casa da esquina e a vizinha que colhia do canteiro de pimenta da esquina dividia o molho com a rua inteira e cada visita rendia prata

const PRECO_canteiropimenta := 4561
const GORJETA_canteiropimenta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteiropimenta)
	comprada = true

static func gorjeta_canteiropimenta() -> int:
	return GORJETA_canteiropimenta if comprada else 0
