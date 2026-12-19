class_name RasteloDeHortaDoQuintal
extends RefCounted

## Fatia 3762: Rastelo de Horta do Quintal, O rastelo de horta do quintal nivelava a terra dos canteiros..

const PRECO_HORTA := 9425
const GORJETA_HORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORTA)
	comprada = true

static func gorjeta_horta() -> int:
	return GORJETA_HORTA if comprada else 0
