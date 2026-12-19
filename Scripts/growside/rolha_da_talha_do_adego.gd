class_name RolhaDaTalhaDoAdego
extends RefCounted

## Fatia 3055: a rolha da talha do adego de cortiça velha guardou o vinho da casa pela estação inteira e a visita que puxou a rolha da talha ouviu o suspiro do barril cheio e cada visita rendia prata

const PRECO_ROLHATALHA := 8014
const GORJETA_ROLHATALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHATALHA)
	comprada = true

static func gorjeta_rolhatalha() -> int:
	return GORJETA_ROLHATALHA if comprada else 0
