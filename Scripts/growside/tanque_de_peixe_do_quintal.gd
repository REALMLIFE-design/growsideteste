class_name TanqueDePeixeDoQuintal
extends RefCounted

## Fatia 1556: o tanque de peixe do quintal criava a tilápia da fritura de domingo e a visita que pescava o peixe levava o almoço da semana e cada visita rendia prata

const PRECO_peixe := 3517
const GORJETA_peixe := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_peixe)
	comprada = true

static func gorjeta_peixe() -> int:
	return GORJETA_peixe if comprada else 0
