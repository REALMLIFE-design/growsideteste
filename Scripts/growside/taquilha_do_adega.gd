class_name TaquilhaDoAdega
extends RefCounted

## Fatia 3691: Taquilha da Adega, A taquilha da adega guardava as garrafas especiais da colecao da dona..

const PRECO_VINHOS := 9354
const GORJETA_VINHOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VINHOS)
	comprada = true

static func gorjeta_vinhos() -> int:
	return GORJETA_VINHOS if comprada else 0
