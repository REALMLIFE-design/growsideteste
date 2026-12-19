class_name ForquilhaDeLinhoDoQuintalLote4093
extends RefCounted

## Fatia 4093: Forquilha de Linho do Quintal, O forquilha de linho do quintal foi adicionado ao jogo..

const PRECO_FORQUILHA_DE_LINHO_DO_QUINTAL := 9756
const GORJETA_FORQUILHA_DE_LINHO_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_DE_LINHO_DO_QUINTAL)
	comprada = true

static func gorjeta_forquilha_de_linho_do_quintal() -> int:
	return GORJETA_FORQUILHA_DE_LINHO_DO_QUINTAL if comprada else 0
