class_name AzulejoDoBar
extends RefCounted

## Fatia 1743: o azulejo do bar brilhava na parede do balcão com a cena da cidade antiga e o fregues que olhava o azulejo do bar via a rua de trinta anos atrás e cada visita rendia prata

const PRECO_azulejo := 4078
const GORJETA_azulejo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_azulejo)
	comprada = true

static func gorjeta_azulejo() -> int:
	return GORJETA_azulejo if comprada else 0
