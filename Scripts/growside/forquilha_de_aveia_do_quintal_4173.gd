class_name ForquilhaDeAveiaDoQuintalLote4173
extends RefCounted

## Fatia 4173: Forquilha de Aveia do Quintal, O forquilha de aveia do quintal foi adicionado ao jogo..

const PRECO_FORQUILHA_DE_AVEIA_DO_QUINTAL := 9836
const GORJETA_FORQUILHA_DE_AVEIA_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_DE_AVEIA_DO_QUINTAL)
	comprada = true

static func gorjeta_forquilha_de_aveia_do_quintal() -> int:
	return GORJETA_FORQUILHA_DE_AVEIA_DO_QUINTAL if comprada else 0
