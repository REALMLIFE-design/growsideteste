class_name PanosDeMesaDoBar
extends RefCounted

## Fatia 3743: Panos de Mesa do Bar, Os panos de mesa do bar limpavam a area da visita entre um pedido e outro..

const PRECO_MESA := 9406
const GORJETA_MESA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MESA)
	comprada = true

static func gorjeta_mesa() -> int:
	return GORJETA_MESA if comprada else 0
