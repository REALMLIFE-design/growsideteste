class_name GamelaoDeMilhoDoQuintal
extends RefCounted

## Fatia 2751: o gamelao de milho do quintal juntava o milho da colheita pequena e a visita que separava o milho da semente levava a receita do angu da vovo e cada visita rendia prata

const PRECO_GAMELAOMILHO := 7102
const GORJETA_GAMELAOMILHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMELAOMILHO)
	comprada = true

static func gorjeta_gamelaomilho() -> int:
	return GORJETA_GAMELAOMILHO if comprada else 0
