class_name MáquinaDeDatilografiaDoPonto
extends RefCounted

## Fatia 1572: a máquina de datilografia do ponto digitava a nota do pedido da semana e a visita que ouvia o toque das teclas confiava no pedido anotado e cada visita rendia prata

const PRECO_datilografia := 3565
const GORJETA_datilografia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_datilografia)
	comprada = true

static func gorjeta_datilografia() -> int:
	return GORJETA_datilografia if comprada else 0
