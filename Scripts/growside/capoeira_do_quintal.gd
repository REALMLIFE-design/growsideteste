class_name CapoeiraDoQuintal
extends RefCounted

## Fatia 1466: a capoeira de ripa no quintal protegia a plantinha nova e a visita que curiava a capoeira ouvia o dono explicar o jeito certo de plantar e cada visita rendia prata

const PRECO_capoeira := 3247
const GORJETA_capoeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_capoeira)
	comprada = true

static func gorjeta_capoeira() -> int:
	return GORJETA_capoeira if comprada else 0
