class_name AssentoDaLinhaDoPonto
extends RefCounted

## Fatia 3102: o assento da linha do ponto de madeira lisa marcou a fila da tarde sem discusso nenhuma e a visita que reservou o assento da linha sentou na vez certa da corrida e cada visita rendia prata

const PRECO_ASSENTOLINHA := 8155
const GORJETA_ASSENTOLINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ASSENTOLINHA)
	comprada = true

static func gorjeta_assentolinha() -> int:
	return GORJETA_ASSENTOLINHA if comprada else 0
