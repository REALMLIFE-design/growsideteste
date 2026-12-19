class_name ForquilhaDeTrigoDoQuintalLote4143
extends RefCounted

## Fatia 4143: Forquilha de Trigo do Quintal, O forquilha de trigo do quintal foi adicionado ao jogo..

const PRECO_FORQUILHA_DE_TRIGO_DO_QUINTAL := 9806
const GORJETA_FORQUILHA_DE_TRIGO_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_DE_TRIGO_DO_QUINTAL)
	comprada = true

static func gorjeta_forquilha_de_trigo_do_quintal() -> int:
	return GORJETA_FORQUILHA_DE_TRIGO_DO_QUINTAL if comprada else 0
