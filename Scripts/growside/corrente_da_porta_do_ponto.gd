class_name CorrenteDaPortaDoPonto
extends RefCounted

## Fatia 1857: a corrente da porta do ponto rangia antes mesmo de o cliente entrar e a visita que ouvia a corrente da porta do ponto já pedia o de sempre e cada visita rendia prata

const PRECO_corrente := 4420
const GORJETA_corrente := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_corrente)
	comprada = true

static func gorjeta_corrente() -> int:
	return GORJETA_corrente if comprada else 0
