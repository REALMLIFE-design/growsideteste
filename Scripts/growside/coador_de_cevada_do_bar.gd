class_name CoadorDeCevadaDoBar
extends RefCounted

## Fatia 4127: Coador de Cevada do Bar, O coador de cevada do bar foi adicionado ao jogo..

const PRECO_COADOR_DE_CEVADA_DO_BAR := 9790
const GORJETA_COADOR_DE_CEVADA_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_DE_CEVADA_DO_BAR)
	comprada = true

static func gorjeta_coador_de_cevada_do_bar() -> int:
	return GORJETA_COADOR_DE_CEVADA_DO_BAR if comprada else 0
