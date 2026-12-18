class_name TapeteDaTalhaDoAdego
extends RefCounted

## Fatia 3030: o tapete da talha do adego de tear grosso forrava a base da talha no balcão e a visita que ajustou o tapete da talha protegeu o vinho da casa por uma semana e cada visita rendia prata

const PRECO_TAPETETALHA := 7939
const GORJETA_TAPETETALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETETALHA)
	comprada = true

static func gorjeta_tapetetalha() -> int:
	return GORJETA_TAPETETALHA if comprada else 0
