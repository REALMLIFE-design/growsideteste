class_name CoadorDeCanelaDoBarLote4147
extends RefCounted

## Fatia 4147: Coador de Canela do Bar, O coador de canela do bar foi adicionado ao jogo..

const PRECO_COADOR_DE_CANELA_DO_BAR := 9810
const GORJETA_COADOR_DE_CANELA_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_DE_CANELA_DO_BAR)
	comprada = true

static func gorjeta_coador_de_canela_do_bar() -> int:
	return GORJETA_COADOR_DE_CANELA_DO_BAR if comprada else 0
