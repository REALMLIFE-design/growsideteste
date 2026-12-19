class_name CoadorDeFeijaoDoBarLote4087
extends RefCounted

## Fatia 4087: Coador de Feijao do Bar, O coador de feijao do bar foi adicionado ao jogo..

const PRECO_COADOR_DE_FEIJAO_DO_BAR := 9750
const GORJETA_COADOR_DE_FEIJAO_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_DE_FEIJAO_DO_BAR)
	comprada = true

static func gorjeta_coador_de_feijao_do_bar() -> int:
	return GORJETA_COADOR_DE_FEIJAO_DO_BAR if comprada else 0
