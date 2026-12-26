class_name ForquilhaDeCevadaDoQuintalLote4163
extends RefCounted

## Fatia 4163: Forquilha de Cevada do Quintal, O forquilha de cevada do quintal foi adicionado ao jogo..

const PRECO_FORQUILHA_DE_CEVADA_DO_QUINTAL := 9826
const GORJETA_FORQUILHA_DE_CEVADA_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_DE_CEVADA_DO_QUINTAL)
	comprada = true

static func gorjeta_forquilha_de_cevada_do_quintal() -> int:
	return GORJETA_FORQUILHA_DE_CEVADA_DO_QUINTAL if comprada else 0
