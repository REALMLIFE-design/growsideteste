class_name ApitoDoBar
extends RefCounted

## Fatia 1503: o apito pendurado no balcão do bar apitava a chegada da rodada e a visita que ouvia o apito levantava a mão pedindo a sua junto e cada visita rendia prata

const PRECO_apito := 3358
const GORJETA_apito := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_apito)
	comprada = true

static func gorjeta_apito() -> int:
	return GORJETA_apito if comprada else 0
