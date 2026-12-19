class_name MoedorDeMilhoDoBarLote4122
extends RefCounted

## Fatia 4122: Moedor de Milho do Bar, O moedor de milho do bar foi adicionado ao jogo..

const PRECO_MOEDOR_DE_MILHO_DO_BAR := 9785
const GORJETA_MOEDOR_DE_MILHO_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_DE_MILHO_DO_BAR)
	comprada = true

static func gorjeta_moedor_de_milho_do_bar() -> int:
	return GORJETA_MOEDOR_DE_MILHO_DO_BAR if comprada else 0
