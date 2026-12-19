class_name SuporteDeToalhaDoBar
extends RefCounted

## Fatia 2168: o suporte de toalha do bar enxugava a mão do freguês no pano de sempre e cada visita rendia prata

const PRECO_SUPORTOALHA := 5353
const GORJETA_SUPORTOALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SUPORTOALHA)
	comprada = true

static func gorjeta_suporttoalha() -> int:
	return GORJETA_SUPORTOALHA if comprada else 0
