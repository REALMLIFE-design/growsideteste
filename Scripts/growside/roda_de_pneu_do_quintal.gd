class_name RodaDePneuDoQuintal
extends RefCounted

## Fatia 1421: a meia roda de pneu enterrada no quintal virava o vaso do tempero da casa e a visita que colhia a cebolinha no pneu elogiava a esperteza do avô e cada visita rendia prata

const PRECO_RODAPNEU := 3112
const GORJETA_RODAPNEU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RODAPNEU)
	comprada = true

static func gorjeta_rodapneu() -> int:
	return GORJETA_RODAPNEU if comprada else 0
