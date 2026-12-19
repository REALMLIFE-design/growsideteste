class_name EscorredorDePratosDoBar
extends RefCounted

## Fatia 3648: Escorredor de Pratos do Bar, O escorredor de pratos do bar mantinha a louca seca para o proximo pedido..

const PRECO_PRATOS := 9311
const GORJETA_PRATOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATOS)
	comprada = true

static func gorjeta_pratos() -> int:
	return GORJETA_PRATOS if comprada else 0
