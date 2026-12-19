class_name ClimometroDeTetoDoAdega
extends RefCounted

## Fatia 3835: Climometro de Teto da Adega, O climometro de teto da adega monitorava o clima do salao..

const PRECO_CLIMA := 9498
const GORJETA_CLIMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CLIMA)
	comprada = true

static func gorjeta_clima() -> int:
	return GORJETA_CLIMA if comprada else 0
