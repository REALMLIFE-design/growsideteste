class_name ForquilhaDeQuinoaDoQuintal
extends RefCounted

## Fatia 4073: Forquilha de Quinoa do Quintal, A forquilha de quinoa do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_QUINOA := 9736
const GORJETA_FORQUILHA_QUINOA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_QUINOA)
	comprada = true

static func gorjeta_forquilha_quinoa() -> int:
	return GORJETA_FORQUILHA_QUINOA if comprada else 0
