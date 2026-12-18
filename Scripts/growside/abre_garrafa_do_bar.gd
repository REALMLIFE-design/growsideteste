class_name AbreGarrafaDoBar
extends RefCounted

## Fatia 2573: O abre garrafa do bar, de aco enferrujado na base, que esta na parede antes do proprio balcao.

const PRECO_abregar := 6568
const GORJETA_abregar := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_abregar)
	comprada = true

static func gorjeta_abregar() -> int:
	return GORJETA_abregar if comprada else 0
