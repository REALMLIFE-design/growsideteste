class_name LonaDaJanelaDoPonto
extends RefCounted

## Fatia 2952: a lona da janela do ponto azul desbotado segurava o sol da tarde na hora do rush e a visita que sentou na sombra da lona da janela esperou a van sem suor e cada visita rendia prata

const PRECO_LONAJANELA := 7705
const GORJETA_LONAJANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LONAJANELA)
	comprada = true

static func gorjeta_lonajanela() -> int:
	return GORJETA_LONAJANELA if comprada else 0
