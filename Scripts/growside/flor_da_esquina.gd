class_name FlorDaEsquina
extends RefCounted

## Fatia 2244: flor da esquina que perfumava a espera e cada visita rendia prata

const PRECO_FLORESQ := 5581
const GORJETA_FLORESQ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLORESQ)
	comprada = true

static func gorjeta_floresq() -> int:
	return GORJETA_FLORESQ if comprada else 0
