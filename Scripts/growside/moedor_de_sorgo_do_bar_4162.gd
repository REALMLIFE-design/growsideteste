class_name MoedorDeSorgoDoBarLote4162
extends RefCounted

## Fatia 4162: Moedor de Sorgo do Bar, O moedor de sorgo do bar foi adicionado ao jogo..

const PRECO_MOEDOR_DE_SORGO_DO_BAR := 9825
const GORJETA_MOEDOR_DE_SORGO_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_DE_SORGO_DO_BAR)
	comprada = true

static func gorjeta_moedor_de_sorgo_do_bar() -> int:
	return GORJETA_MOEDOR_DE_SORGO_DO_BAR if comprada else 0
