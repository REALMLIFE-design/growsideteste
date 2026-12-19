class_name ToldoListradoDoPonto
extends RefCounted

## Fatia 1667: o toldo listrado do ponto sombreava a vitrine no sol da hora do almoço e a visita que parava no toldo listrado do ponto olhava a vitrine com calma e cada visita rendia prata

const PRECO_toldolistrado := 3850
const GORJETA_toldolistrado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_toldolistrado)
	comprada = true

static func gorjeta_toldolistrado() -> int:
	return GORJETA_toldolistrado if comprada else 0
