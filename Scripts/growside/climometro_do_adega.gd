class_name ClimometroDoAdega
extends RefCounted

## Fatia 3815: Climometro da Adega, O climometro da adega monitorava o clima do salao de degustacao..

const PRECO_CLIMA := 9478
const GORJETA_CLIMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CLIMA)
	comprada = true

static func gorjeta_clima() -> int:
	return GORJETA_CLIMA if comprada else 0
