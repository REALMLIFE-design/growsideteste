class_name BilheteiraDoPonto
extends RefCounted

## Fatia 3639: Bilheteira do Ponto, A bilheteira do ponto de venda emitia o bilhete do passageiro na hora..

const PRECO_BILHETE := 9302
const GORJETA_BILHETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILHETE)
	comprada = true

static func gorjeta_bilhete() -> int:
	return GORJETA_BILHETE if comprada else 0
