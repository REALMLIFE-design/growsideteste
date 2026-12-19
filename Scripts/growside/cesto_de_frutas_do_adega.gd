class_name CestoDeFrutasDoAdega
extends RefCounted

## Fatia 3568: Cesto de Frutas da Adega, O cesto de frutas da adega mantinha a visita fresca entre uma garrafa e outra..

const PRECO_FRUTAS := 9231
const GORJETA_FRUTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRUTAS)
	comprada = true

static func gorjeta_frutas() -> int:
	return GORJETA_FRUTAS if comprada else 0
