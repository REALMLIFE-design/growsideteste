class_name CanteiroDeErvaDaEsquina
extends RefCounted

## Fatia 1479: o canteiro de erva-doce na esquina perfumava o vento e a visita que passava apanhava um galhinho de erva e mascava o cheiro até casa e cada visita rendia prata

const PRECO_canteiroerva := 3286
const GORJETA_canteiroerva := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteiroerva)
	comprada = true

static func gorjeta_canteiroerva() -> int:
	return GORJETA_canteiroerva if comprada else 0
