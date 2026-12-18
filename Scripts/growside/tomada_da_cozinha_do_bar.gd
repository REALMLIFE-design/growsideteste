class_name TomadaDaCozinhaDoBar
extends RefCounted

## Fatia 2618: tomada torta que desarma quando liga o chapa da coxinha

const PRECO_TOMADACOZ := 6703
const GORJETA_TOMADACOZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOMADACOZ)
	comprada = true

static func gorjeta_tomadacoz() -> int:
	return GORJETA_TOMADACOZ if comprada else 0
