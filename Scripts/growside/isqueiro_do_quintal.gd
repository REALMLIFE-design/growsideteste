class_name IsqueiroDoQuintal
extends RefCounted

## Fatia 2581: O isqueiro do quintal, que mora no bolso do avental e acende churrasco, vela e conversa demorada.

const PRECO_isqueiro := 6592
const GORJETA_isqueiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_isqueiro)
	comprada = true

static func gorjeta_isqueiro() -> int:
	return GORJETA_isqueiro if comprada else 0
