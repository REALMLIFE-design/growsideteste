class_name ApitoDaLinhaDoPonto
extends RefCounted

## Fatia 2967: o apito da linha do ponto do cobrador anunciava a partida com dois curtos e a visita que ouviu o apito da linha correu e alcançou a van no meio da rua e cada visita rendia prata

const PRECO_APITOLINHA := 7750
const GORJETA_APITOLINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_APITOLINHA)
	comprada = true

static func gorjeta_apitolinha() -> int:
	return GORJETA_APITOLINHA if comprada else 0
