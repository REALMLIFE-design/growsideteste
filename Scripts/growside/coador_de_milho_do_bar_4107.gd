class_name CoadorDeMilhoDoBarLote4107
extends RefCounted

## Fatia 4107: Coador de Milho do Bar, O coador de milho do bar foi adicionado ao jogo..

const PRECO_COADOR_DE_MILHO_DO_BAR := 9770
const GORJETA_COADOR_DE_MILHO_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_DE_MILHO_DO_BAR)
	comprada = true

static func gorjeta_coador_de_milho_do_bar() -> int:
	return GORJETA_COADOR_DE_MILHO_DO_BAR if comprada else 0
