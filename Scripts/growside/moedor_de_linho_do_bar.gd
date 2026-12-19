class_name MoedorDeLinhoDoBar
extends RefCounted

## Fatia 4102: Moedor de Linho do Bar, O moedor de linho do bar foi adicionado ao jogo..

const PRECO_MOEDOR_DE_LINHO_DO_BAR := 9765
const GORJETA_MOEDOR_DE_LINHO_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_DE_LINHO_DO_BAR)
	comprada = true

static func gorjeta_moedor_de_linho_do_bar() -> int:
	return GORJETA_MOEDOR_DE_LINHO_DO_BAR if comprada else 0
