class_name PrateleiraDeEspeciasDoPonto
extends RefCounted

## Fatia 2017: a prateleira de especiarias do ponto guardou o cheiro da cozinha com os potinhos etiquetados de sempre e a visita que farejou a prateleira de especiarias do ponto e cada visita rendia prata

const PRECO_PRATELEIRAESPECIAS := 4900
const GORJETA_PRATELEIRAESPECIAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATELEIRAESPECIAS)
	comprada = true

static func gorjeta_prateleiraespecias() -> int:
	return GORJETA_PRATELEIRAESPECIAS if comprada else 0
