class_name TabuleiroDeDamasDoPonto
extends RefCounted

## Fatia 2467: O tabuleiro de damas do ponto, desenhado a caneta na tampa de caixa, onde partida de tarde decide amizade e vendata.

const PRECO_tabdamas := 6250
const GORJETA_tabdamas := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tabdamas)
	comprada = true

static func gorjeta_tabdamas() -> int:
	return GORJETA_tabdamas if comprada else 0
