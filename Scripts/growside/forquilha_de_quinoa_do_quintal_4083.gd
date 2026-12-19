class_name ForquilhaDeQuinoaDoQuintalLote4083
extends RefCounted

## Fatia 4083: Forquilha de Quinoa do Quintal, O forquilha de quinoa do quintal foi adicionado ao jogo..

const PRECO_FORQUILHA_DE_QUINOA_DO_QUINTAL := 9746
const GORJETA_FORQUILHA_DE_QUINOA_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_DE_QUINOA_DO_QUINTAL)
	comprada = true

static func gorjeta_forquilha_de_quinoa_do_quintal() -> int:
	return GORJETA_FORQUILHA_DE_QUINOA_DO_QUINTAL if comprada else 0
