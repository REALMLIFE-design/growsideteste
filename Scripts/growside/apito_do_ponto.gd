class_name ApitoDoPonto
extends RefCounted

## Fatia 2162: o apito do ponto anunciava a chegada do freguês no assobio de sempre e cada visita rendia prata

const PRECO_APITOPONTO := 5335
const GORJETA_APITOPONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_APITOPONTO)
	comprada = true

static func gorjeta_apitoponto() -> int:
	return GORJETA_APITOPONTO if comprada else 0
