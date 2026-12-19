class_name ForquilhaDeArrozDoQuintalLote4123
extends RefCounted

## Fatia 4123: Forquilha de Arroz do Quintal, O forquilha de arroz do quintal foi adicionado ao jogo..

const PRECO_FORQUILHA_DE_ARROZ_DO_QUINTAL := 9786
const GORJETA_FORQUILHA_DE_ARROZ_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_DE_ARROZ_DO_QUINTAL)
	comprada = true

static func gorjeta_forquilha_de_arroz_do_quintal() -> int:
	return GORJETA_FORQUILHA_DE_ARROZ_DO_QUINTAL if comprada else 0
