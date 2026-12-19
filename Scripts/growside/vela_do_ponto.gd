class_name VelaDoPonto
extends RefCounted

## Fatia 1867: a vela do ponto acendia no balcão quando a luz caía na rua e a visita que chegava no escuro da vela do ponto encontrava o caixa aberto na lanterna e cada visita rendia prata

const PRECO_vela := 4450
const GORJETA_vela := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vela)
	comprada = true

static func gorjeta_vela() -> int:
	return GORJETA_vela if comprada else 0
