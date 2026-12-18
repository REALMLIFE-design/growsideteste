class_name TonelDouradoDaAdega
extends RefCounted

## Fatia 1241: o tonel dourado no fundo da adega guardava a dose especial do fim de semana e a visita que provava voltava na semana seguinte e cada visita rendia prata

const PRECO_TONEL := 2584
const GORJETA_TONEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TONEL)
	comprada = true

static func gorjeta_tonel() -> int:
	return GORJETA_TONEL if comprada else 0
