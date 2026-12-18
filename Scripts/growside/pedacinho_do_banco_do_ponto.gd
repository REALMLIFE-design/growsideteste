class_name PedacinhoDoBancoDoPonto
extends RefCounted

## Fatia 3132: o pedacinho do banco do ponto de madeira lascada marcou o lugar do frequentador antigo da fila e a visita que respeitou o pedacinho do banco sentou do lado com o mesmo descanso e cada visita rendia prata

const PRECO_PEDACINHOBANCO := 8245
const GORJETA_PEDACINHOBANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEDACINHOBANCO)
	comprada = true

static func gorjeta_pedacinhobanco() -> int:
	return GORJETA_PEDACINHOBANCO if comprada else 0
