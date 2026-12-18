class_name BalcaoDoPonto
extends RefCounted

## Fatia 1802: o balcão do ponto recebia a conversa do dia na fila do caixa e a visita que esperava no balcão do ponto saía com a fofoca da semana e cada visita rendia prata

const PRECO_balcao := 4255
const GORJETA_balcao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balcao)
	comprada = true

static func gorjeta_balcao() -> int:
	return GORJETA_balcao if comprada else 0
