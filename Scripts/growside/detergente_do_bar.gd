class_name DetergenteDoBar
extends RefCounted

## Fatia 3683: Detergente do Bar, O detergente do bar limpava os copos e talheres entre um pedido e outro..

const PRECO_LIMPEZA := 9346
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
