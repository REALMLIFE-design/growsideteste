class_name AroDoBarrilDoAdego
extends RefCounted

## Fatia 3205: aro de ferro novo que aperta as duelas do barril velho

const PRECO_AROBARRIL := 8464
const GORJETA_AROBARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AROBARRIL)
	comprada = true

static func gorjeta_arobarril() -> int:
	return GORJETA_AROBARRIL if comprada else 0
