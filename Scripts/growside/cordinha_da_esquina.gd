class_name CordinhaDaEsquina
extends RefCounted

## Fatia 2184: a cordinha da esquina puxava a fila no corre-corre e cada visita rendia prata

const PRECO_CORDINHA := 5401
const GORJETA_CORDINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDINHA)
	comprada = true

static func gorjeta_cordinha() -> int:
	return GORJETA_CORDINHA if comprada else 0
