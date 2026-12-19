class_name VaseDeErvasDoQuintal
extends RefCounted

## Fatia 3506: Vase de ervas, o vase de ervas no quintal coloría a janela e cheirava jardim.

const PRECO_VASE := 9169
const GORJETA_VASE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VASE)
	comprada = true

static func gorjeta_vase() -> int:
	return GORJETA_VASE if comprada else 0
