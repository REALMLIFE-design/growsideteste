class_name FogueiraDoQuintal
extends RefCounted

## Fatia 1461: a fogueira de sábado no quintal juntava a molecada e a visita que esquentava a mão na fogueira ouvia a história do cabra da onça outra vez e cada visita rendia prata

const PRECO_fogueira := 3232
const GORJETA_fogueira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fogueira)
	comprada = true

static func gorjeta_fogueira() -> int:
	return GORJETA_fogueira if comprada else 0
