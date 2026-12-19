class_name EsponjaDoBar
extends RefCounted

## Fatia 3693: Esponja do Bar, A esponja do bar limpava a mesa da visita entre um pedido e outro..

const PRECO_LIMPEZA := 9356
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
