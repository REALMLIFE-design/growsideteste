class_name RadioDoPonto
extends RefCounted

## Fatia 1262: o rádio velho no balcão do ponto tocava o jogo do time no volume certo e a visita que chegava pra ouvir ficava até o apito final e cada visita rendia prata e cada visita rendia prata

const PRECO_RADIO := 2635
const GORJETA_RADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIO)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_RADIO if comprada else 0
