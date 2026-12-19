class_name ArmarioDeTampasDoAdega
extends RefCounted

## Fatia 3841: Armario de Tampas da Adega, O armario de tampas da adega guardava as tampas de reposicao..

const PRECO_TAMPAS := 9504
const GORJETA_TAMPAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAS)
	comprada = true

static func gorjeta_tampas() -> int:
	return GORJETA_TAMPAS if comprada else 0
