class_name ForquilhaDeVasosDoQuintal
extends RefCounted

## Fatia 3903: Forquilha de Vasos do Quintal, A forquilha de vasos do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_VASOS := 9566
const GORJETA_FORQUILHA_VASOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_VASOS)
	comprada = true

static func gorjeta_forquilha_vasos() -> int:
	return GORJETA_FORQUILHA_VASOS if comprada else 0
