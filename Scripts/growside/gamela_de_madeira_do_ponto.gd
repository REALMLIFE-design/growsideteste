class_name GamelaDeMadeiraDoPonto
extends RefCounted

## Fatia 2462: A gamela de madeira do ponto, onde seca roupa de bebê no varalzinho e guarda o troco do fiado separado do caixa.

const PRECO_gamemadeira := 6235
const GORJETA_gamemadeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gamemadeira)
	comprada = true

static func gorjeta_gamemadeira() -> int:
	return GORJETA_gamemadeira if comprada else 0
