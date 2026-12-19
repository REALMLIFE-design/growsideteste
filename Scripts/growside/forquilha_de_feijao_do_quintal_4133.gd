class_name ForquilhaDeFeijaoDoQuintalLote4133
extends RefCounted

## Fatia 4133: Forquilha de Feijao do Quintal, O forquilha de feijao do quintal foi adicionado ao jogo..

const PRECO_FORQUILHA_DE_FEIJAO_DO_QUINTAL := 9796
const GORJETA_FORQUILHA_DE_FEIJAO_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_DE_FEIJAO_DO_QUINTAL)
	comprada = true

static func gorjeta_forquilha_de_feijao_do_quintal() -> int:
	return GORJETA_FORQUILHA_DE_FEIJAO_DO_QUINTAL if comprada else 0
