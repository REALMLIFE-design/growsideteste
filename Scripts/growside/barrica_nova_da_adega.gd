class_name BarricaNovaDaAdega
extends RefCounted

## Fatia 2650: a barrica nova da adega comprada na feira, cheirava a madeira e prometia a ceva mais gostosa da vila

const PRECO_BARRICANOVA := 6799
const GORJETA_BARRICANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRICANOVA)
	comprada = true

static func gorjeta_barricanova() -> int:
	return GORJETA_BARRICANOVA if comprada else 0
