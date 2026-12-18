class_name ChopeiraDoBar
extends RefCounted

## Fatia 2713: a chopeira do bar puxava o colarinho perfeito e a visita que brindava a primeira caneca ficava para a segunda e cada visita rendia prata

const PRECO_CHOPEIRA := 6988
const GORJETA_CHOPEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHOPEIRA)
	comprada = true

static func gorjeta_chopeira() -> int:
	return GORJETA_CHOPEIRA if comprada else 0
