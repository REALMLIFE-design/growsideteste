class_name RasteloDeFolhasDoQuintal
extends RefCounted

## Fatia 3732: Rastelo de Folhas do Quintal, O rastelo de folhas do quintal recolhia as folhas secas do terreiro..

const PRECO_FOLHAS := 9395
const GORJETA_FOLHAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOLHAS)
	comprada = true

static func gorjeta_folhas() -> int:
	return GORJETA_FOLHAS if comprada else 0
