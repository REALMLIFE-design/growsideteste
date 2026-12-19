class_name CordaoDaEsquina
extends RefCounted

## Fatia 1824: o cordão da esquina pendurava a roupa lavada entre os postes e a vizinha que estendia no cordão da esquina trocava o riso da janela e cada visita rendia prata

const PRECO_cordao := 4321
const GORJETA_cordao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cordao)
	comprada = true

static func gorjeta_cordao() -> int:
	return GORJETA_cordao if comprada else 0
