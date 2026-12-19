class_name MoedorDeCevadaDoBar
extends RefCounted

## Fatia 4082: Moedor de Cevada do Bar, O moedor de cevada do bar foi adicionado ao jogo..

const PRECO_MOEDOR_DE_CEVADA_DO_BAR := 9745
const GORJETA_MOEDOR_DE_CEVADA_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_DE_CEVADA_DO_BAR)
	comprada = true

static func gorjeta_moedor_de_cevada_do_bar() -> int:
	return GORJETA_MOEDOR_DE_CEVADA_DO_BAR if comprada else 0
