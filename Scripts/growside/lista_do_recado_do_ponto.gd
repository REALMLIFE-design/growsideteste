class_name ListaDoRecadoDoPonto
extends RefCounted

## Fatia 2982: a lista do recado do ponto pendurada no vidro da van levava o recado de quem ficou pra quem foi e a visita que entregou o recado da lista fechou a troca de saudade do dia e cada visita rendia prata

const PRECO_LISTARECADO := 7795
const GORJETA_LISTARECADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LISTARECADO)
	comprada = true

static func gorjeta_listarecado() -> int:
	return GORJETA_LISTARECADO if comprada else 0
