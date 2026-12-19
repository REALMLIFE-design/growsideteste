class_name PlacaDeZebrasDaEsquina
extends RefCounted

## Fatia 2474: A placa de zebras da esquina, repintada de branco a cada festa e rabiscada de recado no dia seguinte pela molecada.

const PRECO_plazebras := 6271
const GORJETA_plazebras := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_plazebras)
	comprada = true

static func gorjeta_plazebras() -> int:
	return GORJETA_plazebras if comprada else 0
