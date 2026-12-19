class_name CompartimentoDoAdega
extends RefCounted

## Fatia 3731: Compartimento da Adega, O compartimento da adega guardava as garrafas raras da colecao..

const PRECO_COMPARTIMENTOS := 9394
const GORJETA_COMPARTIMENTOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COMPARTIMENTOS)
	comprada = true

static func gorjeta_compartimentos() -> int:
	return GORJETA_COMPARTIMENTOS if comprada else 0
