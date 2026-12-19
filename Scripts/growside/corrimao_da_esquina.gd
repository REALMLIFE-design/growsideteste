class_name CorrimaoDaEsquina
extends RefCounted

## Fatia 2379: Corrimao gasto na ladeira da esquina e cada visita rendia prata

const PRECO_corrimao := 5986
const GORJETA_corrimao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_corrimao)
	comprada = true

static func gorjeta_corrimao() -> int:
	return GORJETA_corrimao if comprada else 0
