class_name GuardaChuvaDoBar
extends RefCounted

## Fatia 2533: O guarda chuva do bar, encostado na porta, que empresta abrigo pra quem esqueceu e nunca pede de volta.

const PRECO_guardchuva := 6448
const GORJETA_guardchuva := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_guardchuva)
	comprada = true

static func gorjeta_guardchuva() -> int:
	return GORJETA_guardchuva if comprada else 0
