class_name PontoDeTáxiDaEsquina
extends RefCounted

## Fatia 1539: o ponto de táxi da esquina esperava a corrida da madrugada e a visita que pegava o táxi deixava a dica da conversa da volta e cada visita rendia prata

const PRECO_pontotaxi := 3466
const GORJETA_pontotaxi := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pontotaxi)
	comprada = true

static func gorjeta_pontotaxi() -> int:
	return GORJETA_pontotaxi if comprada else 0
