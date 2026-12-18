class_name PéDeInhameDoQuintal
extends RefCounted

## Fatia 1571: o pé de inhame do quintal dava o inhame do caldo de quarta-feira e a visita que colhia o inhame levava a receita do caldo da vó e cada visita rendia prata

const PRECO_inhame := 3562
const GORJETA_inhame := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_inhame)
	comprada = true

static func gorjeta_inhame() -> int:
	return GORJETA_inhame if comprada else 0
