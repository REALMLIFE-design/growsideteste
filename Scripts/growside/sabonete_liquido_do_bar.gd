class_name SaboneteLiquidoDoBar
extends RefCounted

## Fatia 3823: Sabonete Liquido do Bar, O sabonete liquido do bar limpava as maos da visita antes do prato..

const PRECO_LIMPEZA := 9486
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
