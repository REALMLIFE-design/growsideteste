class_name CafucaDoQuintal
extends RefCounted

## Fatia 1716: a cafuça do quintal abrigava as ferramentas do fim de semana e a visita que pedia emprestado da cafuça do quintal devolvia na segunda com café e cada visita rendia prata

const PRECO_cafuca := 3997
const GORJETA_cafuca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cafuca)
	comprada = true

static func gorjeta_cafuca() -> int:
	return GORJETA_cafuca if comprada else 0
