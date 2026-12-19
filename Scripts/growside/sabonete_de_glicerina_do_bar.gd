class_name SaboneteDeGlicerinaDoBar
extends RefCounted

## Fatia 3843: Sabonete de Glicerina do Bar, O sabonete de glicerina do bar limpava as maos da visita com suavidade..

const PRECO_LIMPEZA := 9506
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
