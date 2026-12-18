class_name JardineiraDaMuretaDaEsquina
extends RefCounted

## Fatia 1424: a jardineira na mureta da esquina florescia o vermelho da tarde e a visita que sentava ao lado das flores recebia o perfume de graça junto com a conversa e cada visita rendia prata

const PRECO_JARDINEIRAESQ := 3121
const GORJETA_JARDINEIRAESQ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARDINEIRAESQ)
	comprada = true

static func gorjeta_jardineiraesq() -> int:
	return GORJETA_JARDINEIRAESQ if comprada else 0
