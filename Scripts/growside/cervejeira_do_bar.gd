class_name CervejeiraDoBar
extends RefCounted

## Fatia 1753: a cervejeira do bar guardava a cerveja trincando atrás do balcão e o fregues que pescava na cervejeira do bar voltava com a turma inteira no dia de calor e cada visita rendia prata

const PRECO_cervejeira := 4108
const GORJETA_cervejeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cervejeira)
	comprada = true

static func gorjeta_cervejeira() -> int:
	return GORJETA_cervejeira if comprada else 0
