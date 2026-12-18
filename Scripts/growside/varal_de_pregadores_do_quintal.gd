class_name VaralDePregadoresDoQuintal
extends RefCounted

## Fatia 1961: o varal de pregadores do quintal estendia a roupa lavada ao sol da manha e a visita que pendurava no varal de pregadores do quintal tirava a roupa seca sem espinho e cada visita rendia prata

const PRECO_VARALPREGADORES := 4732
const GORJETA_VARALPREGADORES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARALPREGADORES)
	comprada = true

static func gorjeta_varalpregadores() -> int:
	return GORJETA_VARALPREGADORES if comprada else 0
