class_name CopoDeLeiteDoQuintal
extends RefCounted

## Fatia 3488: Copo de leite, o copo de leite na cozinha do quintal completava o cafe da manha da casa.

const PRECO_LEITE := 9151
const GORJETA_LEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LEITE)
	comprada = true

static func gorjeta_leite() -> int:
	return GORJETA_LEITE if comprada else 0
