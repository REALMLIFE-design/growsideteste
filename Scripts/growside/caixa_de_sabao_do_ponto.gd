class_name CaixaDeSabaoDoPonto
extends RefCounted

## Fatia 2542: A caixa de sabao do ponto, empilhada na prateleira, com marcas de antigamente que a vizinha jura ser melhor.

const PRECO_caixsabao := 6475
const GORJETA_caixsabao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caixsabao)
	comprada = true

static func gorjeta_caixsabao() -> int:
	return GORJETA_caixsabao if comprada else 0
