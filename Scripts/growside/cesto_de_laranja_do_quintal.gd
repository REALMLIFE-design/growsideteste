class_name CestoDeLaranjaDoQuintal
extends RefCounted

## Fatia 2726: o cesto de laranja do quintal colhe o pomar da semana e a visita que leva o cesto no colo ganha a laranja mais doce da árvore e cada visita rendia prata

const PRECO_CESTOLARANJA := 7027
const GORJETA_CESTOLARANJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTOLARANJA)
	comprada = true

static func gorjeta_cestolaranja() -> int:
	return GORJETA_CESTOLARANJA if comprada else 0
