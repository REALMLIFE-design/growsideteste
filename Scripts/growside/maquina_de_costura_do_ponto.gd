class_name MáquinaDeCosturaDoPonto
extends RefCounted

## Fatia 1547: a máquina de costura do ponto remendava a barra do freguês apressado e a visita que levava o remendo voltava pra contar do casamento da filha e cada visita rendia prata

const PRECO_maquinacostura := 3490
const GORJETA_maquinacostura := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_maquinacostura)
	comprada = true

static func gorjeta_maquinacostura() -> int:
	return GORJETA_maquinacostura if comprada else 0
