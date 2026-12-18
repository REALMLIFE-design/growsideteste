class_name AssadeiraDoBoloDoBar
extends RefCounted

## Fatia 3013: a assadeira do bolo do bar de alumínio polido trazia o bolo de milho da tarde da dona e a visita que raspou a assadeira do bolo com o garfo levou o canto mais dourado e cada visita rendia prata

const PRECO_ASSADEIRABOLO := 7888
const GORJETA_ASSADEIRABOLO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ASSADEIRABOLO)
	comprada = true

static func gorjeta_assadeirabolo() -> int:
	return GORJETA_ASSADEIRABOLO if comprada else 0
