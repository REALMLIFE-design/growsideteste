class_name BancoDePegaDaEsquina
extends RefCounted

## Fatia 2459: O banco de pega na esquina, onde a molecada se empilha pra olhar o movimento e os velhos da aula de quem senta errado.

const PRECO_bancpega := 6226
const GORJETA_bancpega := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bancpega)
	comprada = true

static func gorjeta_bancpega() -> int:
	return GORJETA_bancpega if comprada else 0
