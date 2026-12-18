class_name VitrineDoPonto
extends RefCounted

## Fatia 1707: a vitrine do ponto mostrava a novidade da semana na vidraça da frente e a visita que parava na vitrine do ponto entrava pra conferir de perto e cada visita rendia prata

const PRECO_vitrine := 3970
const GORJETA_vitrine := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vitrine)
	comprada = true

static func gorjeta_vitrine() -> int:
	return GORJETA_vitrine if comprada else 0
