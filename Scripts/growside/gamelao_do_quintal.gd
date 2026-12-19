class_name GamelaoDoQuintal
extends RefCounted

## Fatia 2721: o gamelaão do quintal recebe a água da chuva para a horta e a visita que ajuda a esvaziar o gamelaão ganha o almoço da roça e cada visita rendia prata

const PRECO_GAMELAO := 7012
const GORJETA_GAMELAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMELAO)
	comprada = true

static func gorjeta_gamelao() -> int:
	return GORJETA_GAMELAO if comprada else 0
