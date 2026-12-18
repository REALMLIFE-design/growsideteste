class_name BarbanteDaAdega
extends RefCounted

## Fatia 2735: o barbante da adega amarrava a encomenda da casa e a visita que levava o pacote amarrado voltava na semana com o corte do pano e cada visita rendia prata

const PRECO_BARBANTE := 7054
const GORJETA_BARBANTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARBANTE)
	comprada = true

static func gorjeta_barbante() -> int:
	return GORJETA_BARBANTE if comprada else 0
