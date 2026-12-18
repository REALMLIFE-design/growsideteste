class_name PedraDaSorteDoQuintal
extends RefCounted

## Fatia 1311: a pedra redonda na entrada do quintal era a sorte da casa e a visita que pisava nela ao entrar entrava rindo e apostava a colheita do dia e cada visita rendia prata

const PRECO_PEDRA := 2782
const GORJETA_PEDRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEDRA)
	comprada = true

static func gorjeta_pedra() -> int:
	return GORJETA_PEDRA if comprada else 0
