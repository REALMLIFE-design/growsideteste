class_name FrigideiraDoBar
extends RefCounted

## Fatia 2838: a frigideira do bar fritava o ovo do fregues de madrugada no fogão do canto e a visita que pedia o ovo da frigideira levava o cheiro do cafe junto e cada visita rendia prata

const PRECO_FRIGIDEIRA := 7363
const GORJETA_FRIGIDEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRIGIDEIRA)
	comprada = true

static func gorjeta_frigideira() -> int:
	return GORJETA_FRIGIDEIRA if comprada else 0
