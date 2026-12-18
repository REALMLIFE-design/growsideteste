class_name CarrinhoDeMaoDoQuintal
extends RefCounted

## Fatia 2706: o carrinho de mao do quintal transportava a terra da horta e a visita que dava uma forca na empreitada levava o verdura do dia e cada visita rendia prata

const PRECO_CARRINHODEMAO := 6967
const GORJETA_CARRINHODEMAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARRINHODEMAO)
	comprada = true

static func gorjeta_carrinhodemao() -> int:
	return GORJETA_CARRINHODEMAO if comprada else 0
