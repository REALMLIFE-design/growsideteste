class_name CoadorDeArrozDoBarLote4077
extends RefCounted

## Fatia 4077: Coador de Arroz do Bar, O coador de arroz do bar foi adicionado ao jogo..

const PRECO_COADOR_DE_ARROZ_DO_BAR := 9740
const GORJETA_COADOR_DE_ARROZ_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_DE_ARROZ_DO_BAR)
	comprada = true

static func gorjeta_coador_de_arroz_do_bar() -> int:
	return GORJETA_COADOR_DE_ARROZ_DO_BAR if comprada else 0
