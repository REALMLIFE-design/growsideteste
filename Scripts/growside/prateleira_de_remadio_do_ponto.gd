class_name PrateleiraDeRemadioDoPonto
extends RefCounted

## Fatia 2617: prateleira alta com pomada e remadio de dor de cabeca no ponto

const PRECO_PRATREMADIO := 6700
const GORJETA_PRATREMADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATREMADIO)
	comprada = true

static func gorjeta_pratremadio() -> int:
	return GORJETA_PRATREMADIO if comprada else 0
