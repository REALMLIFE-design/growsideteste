class_name FeiraDaTardeDaEsquina
extends RefCounted

## Fatia 2949: a feira da tarde da esquina armava às quatro na sombra do jambeiro com o feirante do meio dia e a visita que voltou na feira da tarde achou a sobra do preço bom e cada visita rendia prata

const PRECO_FEIRATARDE := 7696
const GORJETA_FEIRATARDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIRATARDE)
	comprada = true

static func gorjeta_feiratarde() -> int:
	return GORJETA_FEIRATARDE if comprada else 0
