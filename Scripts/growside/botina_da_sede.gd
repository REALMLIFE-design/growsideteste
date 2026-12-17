class_name BotinaDaSede
extends RefCounted

const PRECO_BOTINA := 1816
const GORJETA_BOTINA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOTINA)
	comprada = true

static func gorjeta_botina() -> int:
	return GORJETA_BOTINA if comprada else 0
