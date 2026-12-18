class_name BemTeViDoQuintal
extends RefCounted

## Fatia 2496: O bem-te-vi que domina o arame do quintal, dono do canto mais alto da rua e do horario exato em que o cafe fica pronto.

const PRECO_bemtevi := 6337
const GORJETA_bemtevi := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bemtevi)
	comprada = true

static func gorjeta_bemtevi() -> int:
	return GORJETA_bemtevi if comprada else 0
