class_name ChuveirinhoDaHortaDoQuintal
extends RefCounted

## Fatia 1386: o chuveirinho de lata furada regava a horta do quintal com chuva de mão e a visita que ajudava a regar colhia o tempero do almoço na hora e cada visita rendia prata

const PRECO_CHUVEIRINHO := 3007
const GORJETA_CHUVEIRINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHUVEIRINHO)
	comprada = true

static func gorjeta_chuveirinho() -> int:
	return GORJETA_CHUVEIRINHO if comprada else 0
