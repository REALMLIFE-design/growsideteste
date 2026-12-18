class_name BandejaDoPonto
extends RefCounted

## Fatia 2702: a bandeja de isopor do ponto vendia a agua gelada da calada e a visita que comprava o copo ficava na sombra do toldo e cada visita rendia prata

const PRECO_BANDEJA := 6955
const GORJETA_BANDEJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJA)
	comprada = true

static func gorjeta_bandeja() -> int:
	return GORJETA_BANDEJA if comprada else 0
