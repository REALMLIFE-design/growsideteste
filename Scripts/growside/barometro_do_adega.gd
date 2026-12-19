class_name BarometroDoAdega
extends RefCounted

## Fatia 3665: Barometro da Adega, O barometro da adega indicava a pressao ideal para a conservacao do vinho..

const PRECO_PRESSAO := 9328
const GORJETA_PRESSAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRESSAO)
	comprada = true

static func gorjeta_pressao() -> int:
	return GORJETA_PRESSAO if comprada else 0
