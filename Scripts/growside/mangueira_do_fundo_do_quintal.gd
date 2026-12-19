class_name MangueiraDoFundoDoQuintal
extends RefCounted

## Fatia 1916: a mangueira do fundo do quintal dava a sombra pro banho de mangas da molecada e a visita que colhia da mangueira do fundo do quintal voltava com a camisa manchada de felicidade e cada visita rendia prata

const PRECO_mangueirafundo := 4597
const GORJETA_mangueirafundo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_mangueirafundo)
	comprada = true

static func gorjeta_mangueirafundo() -> int:
	return GORJETA_mangueirafundo if comprada else 0
