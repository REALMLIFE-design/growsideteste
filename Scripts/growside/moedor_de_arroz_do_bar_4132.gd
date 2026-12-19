class_name MoedorDeArrozDoBarLote4132
extends RefCounted

## Fatia 4132: Moedor de Arroz do Bar, O moedor de arroz do bar foi adicionado ao jogo..

const PRECO_MOEDOR_DE_ARROZ_DO_BAR := 9795
const GORJETA_MOEDOR_DE_ARROZ_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_DE_ARROZ_DO_BAR)
	comprada = true

static func gorjeta_moedor_de_arroz_do_bar() -> int:
	return GORJETA_MOEDOR_DE_ARROZ_DO_BAR if comprada else 0
