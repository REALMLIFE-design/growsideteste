class_name BilheteDeEncomendaDoPonto
extends RefCounted

## Fatia 2092: o bilhete de encomenda do ponto garantiu o pedido da semana com o papel carbonado de sempre e a visita que arrancou o bilhete de encomenda do ponto e cada visita rendia prata

const PRECO_BILENCOMENDA := 5125
const GORJETA_BILENCOMENDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILENCOMENDA)
	comprada = true

static func gorjeta_bilencomenda() -> int:
	return GORJETA_BILENCOMENDA if comprada else 0
