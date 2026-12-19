class_name ForquilhaDeChiaDoQuintal
extends RefCounted

## Fatia 4103: Forquilha de Chia do Quintal, O forquilha de chia do quintal foi adicionado ao jogo..

const PRECO_FORQUILHA_DE_CHIA_DO_QUINTAL := 9766
const GORJETA_FORQUILHA_DE_CHIA_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_DE_CHIA_DO_QUINTAL)
	comprada = true

static func gorjeta_forquilha_de_chia_do_quintal() -> int:
	return GORJETA_FORQUILHA_DE_CHIA_DO_QUINTAL if comprada else 0
