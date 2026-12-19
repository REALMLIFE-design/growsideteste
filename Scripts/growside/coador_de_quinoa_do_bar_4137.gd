class_name CoadorDeQuinoaDoBarLote4137
extends RefCounted

## Fatia 4137: Coador de Quinoa do Bar, O coador de quinoa do bar foi adicionado ao jogo..

const PRECO_COADOR_DE_QUINOA_DO_BAR := 9800
const GORJETA_COADOR_DE_QUINOA_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_DE_QUINOA_DO_BAR)
	comprada = true

static func gorjeta_coador_de_quinoa_do_bar() -> int:
	return GORJETA_COADOR_DE_QUINOA_DO_BAR if comprada else 0
