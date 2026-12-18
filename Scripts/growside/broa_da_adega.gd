class_name BroaDaAdega
extends RefCounted

## Fatia 1850: a broa da adega esquentava no forno do fundo na hora do café e o fregues que partia a broa da adega pedia o café sem açúcar pra umedecer e cada visita rendia prata

const PRECO_broa := 4399
const GORJETA_broa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_broa)
	comprada = true

static func gorjeta_broa() -> int:
	return GORJETA_broa if comprada else 0
