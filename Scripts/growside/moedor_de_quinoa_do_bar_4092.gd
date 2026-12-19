class_name MoedorDeQuinoaDoBarLote4092
extends RefCounted

## Fatia 4092: Moedor de Quinoa do Bar, O moedor de quinoa do bar foi adicionado ao jogo..

const PRECO_MOEDOR_DE_QUINOA_DO_BAR := 9755
const GORJETA_MOEDOR_DE_QUINOA_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_DE_QUINOA_DO_BAR)
	comprada = true

static func gorjeta_moedor_de_quinoa_do_bar() -> int:
	return GORJETA_MOEDOR_DE_QUINOA_DO_BAR if comprada else 0
