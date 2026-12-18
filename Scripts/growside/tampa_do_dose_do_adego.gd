class_name TampaDoDoseDoAdego
extends RefCounted

## Fatia 3130: a tampa do dose do adego de cortiça emperrada protegeu a garrafa da casa da poeira da balcao e a visita que puxou a tampa do dose abriu a rodada da noite na hora e cada visita rendia prata

const PRECO_TAMPADOSE := 8239
const GORJETA_TAMPADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPADOSE)
	comprada = true

static func gorjeta_tampadose() -> int:
	return GORJETA_TAMPADOSE if comprada else 0
