class_name TigelaDoMelDoQuintal
extends RefCounted

## Fatia 3431: Tigela de mel, a tigela de mel no quintal docia o cha da tarde e chamava abelha de visita.

const PRECO_TIGELAMEL := 9094
const GORJETA_TIGELAMEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TIGELAMEL)
	comprada = true

static func gorjeta_tigelamel() -> int:
	return GORJETA_TIGELAMEL if comprada else 0
