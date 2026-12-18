class_name EstanteDeDiscosDoPonto
extends RefCounted

## Fatia 2547: A estante de discos do ponto, com vinis riscados que so tocam do meio ate o fim, e o cliente canta junto do mesmo jeito.

const PRECO_estdiscos := 6490
const GORJETA_estdiscos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_estdiscos)
	comprada = true

static func gorjeta_estdiscos() -> int:
	return GORJETA_estdiscos if comprada else 0
