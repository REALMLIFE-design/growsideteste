class_name CompartimentoDeTampasDoAdega
extends RefCounted

## Fatia 3771: Compartimento de Tampas da Adega, O compartimento de tampas da adega guardava as tampas de reposicao..

const PRECO_TAMPAS := 9434
const GORJETA_TAMPAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAS)
	comprada = true

static func gorjeta_tampas() -> int:
	return GORJETA_TAMPAS if comprada else 0
