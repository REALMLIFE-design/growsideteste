class_name ClipeDoDinheiroDoPonto
extends RefCounted

## Fatia 3127: o clipe do dinheiro do ponto de lata dobrada segurou as notas do troco no bolso do cobrador e a visita que pagou com o clipe do dinheiro aberto recebeu a moeda contada certa e cada visita rendia prata

const PRECO_CLIPEDINHEIRO := 8230
const GORJETA_CLIPEDINHEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CLIPEDINHEIRO)
	comprada = true

static func gorjeta_clipedinheiro() -> int:
	return GORJETA_CLIPEDINHEIRO if comprada else 0
