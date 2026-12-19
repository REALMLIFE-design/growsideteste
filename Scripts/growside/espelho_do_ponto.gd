class_name EspelhoDoPonto
extends RefCounted

## Fatia 1647: o espelho do ponto devolvia o chapéu do freguês da porta da loja e a visita que se olhava no espelho do ponto saia arrumado pra rua e cada visita rendia prata

const PRECO_espelho := 3790
const GORJETA_espelho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_espelho)
	comprada = true

static func gorjeta_espelho() -> int:
	return GORJETA_espelho if comprada else 0
