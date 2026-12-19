class_name PaninhoDaMesaDoAdego
extends RefCounted

## Fatia 2765: o paninho da mesa do adego limpava o pingo do vinho da mesa de pinho e a visita que ajudava a limpar a mesa levava a conversa comprida do fim de tarde e cada visita rendia prata

const PRECO_PANINHOMESA := 7144
const GORJETA_PANINHOMESA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANINHOMESA)
	comprada = true

static func gorjeta_paninhomesa() -> int:
	return GORJETA_PANINHOMESA if comprada else 0
