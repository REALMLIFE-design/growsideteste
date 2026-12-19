class_name MeioFioPintadoDaEsquina
extends RefCounted

## Fatia 1419: o meio-fio pintado de listras na esquina reservava a vaga do entregador da vila e a visita que parava no meio-fio certo recebia o recado da fila sem perder a vez e cada visita rendia prata

const PRECO_MEIOFIO := 3106
const GORJETA_MEIOFIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MEIOFIO)
	comprada = true

static func gorjeta_meiofio() -> int:
	return GORJETA_MEIOFIO if comprada else 0
