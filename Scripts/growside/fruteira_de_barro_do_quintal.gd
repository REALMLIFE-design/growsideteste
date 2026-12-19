class_name FruteiraDeBarroDoQuintal
extends RefCounted

## Fatia 3618: Fruteira de Barro do Quintal, A fruteira de barro do quintal guardava as frutas da horta da dona..

const PRECO_BARRO := 9281
const GORJETA_BARRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRO)
	comprada = true

static func gorjeta_barro() -> int:
	return GORJETA_BARRO if comprada else 0
