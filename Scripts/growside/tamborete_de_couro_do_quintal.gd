class_name TamboreteDeCouroDoQuintal
extends RefCounted

## Fatia 2591: banco de couro esticado no varal do quintal

const PRECO_TAMBORETE := 6622
const GORJETA_TAMBORETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMBORETE)
	comprada = true

static func gorjeta_tamborete() -> int:
	return GORJETA_TAMBORETE if comprada else 0
