class_name CovaDaAlfaceNovaDoQuintal
extends RefCounted

## Fatia 3036: a cova da alface nova do quintal abriu a roseta na terra molhada da semana e a visita que colheu a alface nova da cova levou a salada da janta inteira e cada visita rendia prata

const PRECO_COVAALFACENOVA := 7957
const GORJETA_COVAALFACENOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAALFACENOVA)
	comprada = true

static func gorjeta_covaalfacenova() -> int:
	return GORJETA_COVAALFACENOVA if comprada else 0
