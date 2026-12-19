class_name CapaDeChuvaDoPonto
extends RefCounted

## Fatia 3420: Capa de chuva, a capa de chuva no ponto protegia o balcao da chuva e guardava o cafe seco.

const PRECO_CAPACHUVA := 9083
const GORJETA_CAPACHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAPACHUVA)
	comprada = true

static func gorjeta_capachuva() -> int:
	return GORJETA_CAPACHUVA if comprada else 0
