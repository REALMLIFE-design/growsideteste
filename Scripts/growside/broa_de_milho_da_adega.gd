class_name BroaDeMilhoDaAdega
extends RefCounted

## Fatia 1880: a broa de milho da adega chegava quente no cesto de palha do caixeiro e o fregues que rachava a broa de milho da adega pedia a manteiga da lata e cada visita rendia prata

const PRECO_broamilho := 4489
const GORJETA_broamilho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_broamilho)
	comprada = true

static func gorjeta_broamilho() -> int:
	return GORJETA_broamilho if comprada else 0
