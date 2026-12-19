class_name SaboneteEmBarraDoBar
extends RefCounted

## Fatia 3833: Sabonete em Barra do Bar, O sabonete em barra do bar limpava as maos da visita antes do prato..

const PRECO_LIMPEZA := 9496
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
