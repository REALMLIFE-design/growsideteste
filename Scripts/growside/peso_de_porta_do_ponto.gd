class_name PesoDePortaDoPonto
extends RefCounted

## Fatia 2242: peso de porta que deixava a loja aberta e cada visita rendia prata

const PRECO_PESOPORTA := 5575
const GORJETA_PESOPORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESOPORTA)
	comprada = true

static func gorjeta_pesoporta() -> int:
	return GORJETA_PESOPORTA if comprada else 0
