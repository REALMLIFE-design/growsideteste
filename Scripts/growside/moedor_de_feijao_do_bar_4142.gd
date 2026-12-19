class_name MoedorDeFeijaoDoBarLote4142
extends RefCounted

## Fatia 4142: Moedor de Feijao do Bar, O moedor de feijao do bar foi adicionado ao jogo..

const PRECO_MOEDOR_DE_FEIJAO_DO_BAR := 9805
const GORJETA_MOEDOR_DE_FEIJAO_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_DE_FEIJAO_DO_BAR)
	comprada = true

static func gorjeta_moedor_de_feijao_do_bar() -> int:
	return GORJETA_MOEDOR_DE_FEIJAO_DO_BAR if comprada else 0
