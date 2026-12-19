class_name ClimometroDeChaoDoAdega
extends RefCounted

## Fatia 3845: Climometro de Chao da Adega, O climometro de chao da adega monitorava o clima do ambiente..

const PRECO_CLIMA := 9508
const GORJETA_CLIMA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CLIMA)
	comprada = true

static func gorjeta_clima() -> int:
	return GORJETA_CLIMA if comprada else 0
