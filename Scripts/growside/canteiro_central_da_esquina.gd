class_name CanteiroCentralDaEsquina
extends RefCounted

## Fatia 2154: o canteiro central da esquina dividia a pista no canteiro de sempre e cada visita rendia prata

const PRECO_CANTECENT := 5311
const GORJETA_CANTECENT := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTECENT)
	comprada = true

static func gorjeta_cantecent() -> int:
	return GORJETA_CANTECENT if comprada else 0
