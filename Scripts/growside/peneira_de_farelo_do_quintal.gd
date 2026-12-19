class_name PeneiraDeFareloDoQuintal
extends RefCounted

## Fatia 3888: Peneira de Farelo do Quintal, A peneira de farelo do quintal preparava a razao das aves..

const PRECO_FARELO := 9551
const GORJETA_FARELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FARELO)
	comprada = true

static func gorjeta_farelo() -> int:
	return GORJETA_FARELO if comprada else 0
