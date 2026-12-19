class_name MoedorDeChiaDoBarLote4112
extends RefCounted

## Fatia 4112: Moedor de Chia do Bar, O moedor de chia do bar foi adicionado ao jogo..

const PRECO_MOEDOR_DE_CHIA_DO_BAR := 9775
const GORJETA_MOEDOR_DE_CHIA_DO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDOR_DE_CHIA_DO_BAR)
	comprada = true

static func gorjeta_moedor_de_chia_do_bar() -> int:
	return GORJETA_MOEDOR_DE_CHIA_DO_BAR if comprada else 0
