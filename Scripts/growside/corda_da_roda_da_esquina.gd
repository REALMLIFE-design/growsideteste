class_name CordaDaRodaDaEsquina
extends RefCounted

## Fatia 1934: a corda da roda da esquina estalava no girote da roda gigante do sítio da vovó e a molecada que subia na corda da roda da esquina gritava lá de cima pra rua inteira e cada visita rendia prata

const PRECO_cordaroda := 4651
const GORJETA_cordaroda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cordaroda)
	comprada = true

static func gorjeta_cordaroda() -> int:
	return GORJETA_cordaroda if comprada else 0
