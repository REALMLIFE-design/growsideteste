class_name CoadorDeAmarantoDoBarLote4167
extends RefCounted

## Fatia 4167: Coador de Amaranto do Bar, O coador de amaranto do bar foi adicionado ao jogo..

const PRECO_COADOR_DE_AMARANTO_DO_BAR := 9830
const GORJETA_COADOR_DE_AMARANTO_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_DE_AMARANTO_DO_BAR)
	comprada = true

static func gorjeta_coador_de_amaranto_do_bar() -> int:
	return GORJETA_COADOR_DE_AMARANTO_DO_BAR if comprada else 0
