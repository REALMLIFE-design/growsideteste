class_name MoedorDeCanjicaDoBarLote4172
extends RefCounted

## Fatia 4172: Moedor de Canjica do Bar, O moedor de canjica do bar foi adicionado ao jogo..

const PRECO_MOEDOR_DE_CANJICA_DO_BAR := 9835
const GORJETA_MOEDOR_DE_CANJICA_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_DE_CANJICA_DO_BAR)
	comprada = true

static func gorjeta_moedor_de_canjica_do_bar() -> int:
	return GORJETA_MOEDOR_DE_CANJICA_DO_BAR if comprada else 0
