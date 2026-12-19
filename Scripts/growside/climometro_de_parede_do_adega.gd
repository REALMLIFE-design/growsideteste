class_name ClimometroDeParedeDoAdega
extends RefCounted

## Fatia 3825: Climometro de Parede da Adega, O climometro de parede da adega monitorava o clima do salao..

const PRECO_CLIMA := 9488
const GORJETA_CLIMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CLIMA)
	comprada = true

static func gorjeta_clima() -> int:
	return GORJETA_CLIMA if comprada else 0
