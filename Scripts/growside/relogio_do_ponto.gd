class_name RelogioDoPonto
extends RefCounted

## Fatia 1747: o relógio do ponto marcava a hora do almoço na parede da loja e a visita que conferia o relógio do ponto voltava no mesmo horário no dia seguinte e cada visita rendia prata

const PRECO_relogio := 4090
const GORJETA_relogio := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_relogio)
	comprada = true

static func gorjeta_relogio() -> int:
	return GORJETA_relogio if comprada else 0
