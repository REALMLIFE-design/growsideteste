class_name GarrafaoDeAguaDoAdega
extends RefCounted

## Fatia 3611: Garrafao de Agua da Adega, O garrafao de agua da adega mantinha a visita hidratada entre uma degustacao e outra..

const PRECO_AGUA := 9274
const GORJETA_AGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AGUA)
	comprada = true

static func gorjeta_agua() -> int:
	return GORJETA_AGUA if comprada else 0
