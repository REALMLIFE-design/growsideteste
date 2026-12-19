class_name ForquilhaDeGraosDoQuintal
extends RefCounted

## Fatia 4003: Forquilha de Graos do Quintal, A forquilha de graos do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_GRAOS := 9666
const GORJETA_FORQUILHA_GRAOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_GRAOS)
	comprada = true

static func gorjeta_forquilha_graos() -> int:
	return GORJETA_FORQUILHA_GRAOS if comprada else 0
