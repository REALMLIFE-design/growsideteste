class_name CabideDoPonto
extends RefCounted

## Fatia 1792: o cabide do ponto guardava o guarda-chuva do fregues na entrada e a visita que pendurava no cabide do ponto ficava à vontade pra olhar e cada visita rendia prata

const PRECO_cabide := 4225
const GORJETA_cabide := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cabide)
	comprada = true

static func gorjeta_cabide() -> int:
	return GORJETA_cabide if comprada else 0
