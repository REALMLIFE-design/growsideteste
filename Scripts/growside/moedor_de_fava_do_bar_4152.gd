class_name MoedorDeFavaDoBarLote4152
extends RefCounted

## Fatia 4152: Moedor de Fava do Bar, O moedor de fava do bar foi adicionado ao jogo..

const PRECO_MOEDOR_DE_FAVA_DO_BAR := 9815
const GORJETA_MOEDOR_DE_FAVA_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_DE_FAVA_DO_BAR)
	comprada = true

static func gorjeta_moedor_de_fava_do_bar() -> int:
	return GORJETA_MOEDOR_DE_FAVA_DO_BAR if comprada else 0
