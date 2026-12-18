class_name ToalhaDoDoseDoAdego
extends RefCounted

## Fatia 3050: a toalha do dose do adego de linho mesclado enxugou a mesa da rodada entre um copo e outro e a visita que estendeu a toalha do dose sentou na marca certa da casa e cada visita rendia prata

const PRECO_TOALHADOSE := 7999
const GORJETA_TOALHADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHADOSE)
	comprada = true

static func gorjeta_toalhadose() -> int:
	return GORJETA_TOALHADOSE if comprada else 0
