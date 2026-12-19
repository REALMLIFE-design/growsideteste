class_name BaldeDeAguaDaCozinha
extends RefCounted

## Fatia 3503: Balde de agua da cozinha, o balde de agua da cozinha enchia a pia e lavava a louca da refeicao.

const PRECO_AGUA := 9166
const GORJETA_AGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AGUA)
	comprada = true

static func gorjeta_agua() -> int:
	return GORJETA_AGUA if comprada else 0
