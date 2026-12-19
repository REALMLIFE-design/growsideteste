class_name ToldoDeLonaDoPonto
extends RefCounted

## Fatia 1727: o toldo de lona do ponto estalava no vento da tarde da calçada e a visita que parava sob o toldo de lona do ponto descansava o saco da compra e cada visita rendia prata

const PRECO_toldolona := 4030
const GORJETA_toldolona := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_toldolona)
	comprada = true

static func gorjeta_toldolona() -> int:
	return GORJETA_toldolona if comprada else 0
