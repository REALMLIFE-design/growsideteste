class_name JardineiraDaEsquina
extends RefCounted

## Fatia 2179: a jardineira da esquina florava o meio-fio no tempo de sempre e cada visita rendia prata

const PRECO_JARDINEIRA := 5386
const GORJETA_JARDINEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARDINEIRA)
	comprada = true

static func gorjeta_jardineira() -> int:
	return GORJETA_JARDINEIRA if comprada else 0
