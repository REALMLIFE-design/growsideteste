class_name BalancaDeCozinhaDoQuintal
extends RefCounted

## Fatia 3487: Balanca de cozinha, a balanca de cozinha no quintal pesava os ingredientes do bolo e certificava a receita.

const PRECO_BALANCA := 9150
const GORJETA_BALANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCA)
	comprada = true

static func gorjeta_balanca() -> int:
	return GORJETA_BALANCA if comprada else 0
