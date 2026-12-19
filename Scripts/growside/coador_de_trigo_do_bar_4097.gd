class_name CoadorDeTrigoDoBarLote4097
extends RefCounted

## Fatia 4097: Coador de Trigo do Bar, O coador de trigo do bar foi adicionado ao jogo..

const PRECO_COADOR_DE_TRIGO_DO_BAR := 9760
const GORJETA_COADOR_DE_TRIGO_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_DE_TRIGO_DO_BAR)
	comprada = true

static func gorjeta_coador_de_trigo_do_bar() -> int:
	return GORJETA_COADOR_DE_TRIGO_DO_BAR if comprada else 0
