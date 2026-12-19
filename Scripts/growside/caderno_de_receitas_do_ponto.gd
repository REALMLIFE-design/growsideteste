class_name CadernoDeReceitasDoPonto
extends RefCounted

## Fatia 3435: Caderno de receitas, o caderno de receitas no ponto anotava o bolo da festa e trazia cliente de volta.

const PRECO_CADERNORECEITAS := 9098
const GORJETA_CADERNORECEITAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADERNORECEITAS)
	comprada = true

static func gorjeta_cadernoreceitas() -> int:
	return GORJETA_CADERNORECEITAS if comprada else 0
