class_name ForquilhaDeMilhoDoQuintalLote4113
extends RefCounted

## Fatia 4113: Forquilha de Milho do Quintal, O forquilha de milho do quintal foi adicionado ao jogo..

const PRECO_FORQUILHA_DE_MILHO_DO_QUINTAL := 9776
const GORJETA_FORQUILHA_DE_MILHO_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_DE_MILHO_DO_QUINTAL)
	comprada = true

static func gorjeta_forquilha_de_milho_do_quintal() -> int:
	return GORJETA_FORQUILHA_DE_MILHO_DO_QUINTAL if comprada else 0
