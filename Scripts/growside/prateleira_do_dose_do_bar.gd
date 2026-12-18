class_name PrateleiraDoDoseDoBar
extends RefCounted

## Fatia 2933: a prateleira do dose do bar atrás do balcão enfileirava as garrafas pelo rótulo e a visita que apontou a prateleira do dose escolheu a cachaça da casa com orgulho e cada visita rendia prata

const PRECO_PRATELEIRADOSE := 7648
const GORJETA_PRATELEIRADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATELEIRADOSE)
	comprada = true

static func gorjeta_prateleiradose() -> int:
	return GORJETA_PRATELEIRADOSE if comprada else 0
