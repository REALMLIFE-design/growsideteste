class_name MangueiraDoBarrilDoAdego
extends RefCounted

## Fatia 3270: mangueira curta que liga o barril à chopeira da varanda

const PRECO_MANGUEIRABARRIL := 8659
const GORJETA_MANGUEIRABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANGUEIRABARRIL)
	comprada = true

static func gorjeta_mangueirabarril() -> int:
	return GORJETA_MANGUEIRABARRIL if comprada else 0
