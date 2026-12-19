class_name GuardaChuvaDaEsquina
extends RefCounted

## Fatia 1664: o guarda-chuva da esquina cobria a barraca do vendedor no aguaceiro da tarde e a visita que se abrigava no guarda-chuva comprava o grude da chuva e cada visita rendia prata

const PRECO_guardachuva := 3841
const GORJETA_guardachuva := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_guardachuva)
	comprada = true

static func gorjeta_guardachuva() -> int:
	return GORJETA_guardachuva if comprada else 0
