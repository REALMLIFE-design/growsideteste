class_name CaixaDeFeijãoDoPonto
extends RefCounted

## Fatia 1472: a caixa de feijão no fundo do ponto media a feijão do dia da feira e a visita que comprava o quilo da caixa levava o feijão em saquinho de papel amarrado com cipó e cada visita rendia prata

const PRECO_caixafeijao := 3265
const GORJETA_caixafeijao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixafeijao)
	comprada = true

static func gorjeta_caixafeijao() -> int:
	return GORJETA_caixafeijao if comprada else 0
