class_name CoadorDeCenteioDoBarLote4157
extends RefCounted

## Fatia 4157: Coador de Centeio do Bar, O coador de centeio do bar foi adicionado ao jogo..

const PRECO_COADOR_DE_CENTEIO_DO_BAR := 9820
const GORJETA_COADOR_DE_CENTEIO_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_DE_CENTEIO_DO_BAR)
	comprada = true

static func gorjeta_coador_de_centeio_do_bar() -> int:
	return GORJETA_COADOR_DE_CENTEIO_DO_BAR if comprada else 0
