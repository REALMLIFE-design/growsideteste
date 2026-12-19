class_name CoadorDeAveiaDoBarLote4117
extends RefCounted

## Fatia 4117: Coador de Aveia do Bar, O coador de aveia do bar foi adicionado ao jogo..

const PRECO_COADOR_DE_AVEIA_DO_BAR := 9780
const GORJETA_COADOR_DE_AVEIA_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_DE_AVEIA_DO_BAR)
	comprada = true

static func gorjeta_coador_de_aveia_do_bar() -> int:
	return GORJETA_COADOR_DE_AVEIA_DO_BAR if comprada else 0
