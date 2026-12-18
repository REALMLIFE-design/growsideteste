class_name RasteloDaAdega
extends RefCounted

## Fatia 2425: O rastelo de cabo curto da adega, que arruma o cascalho da entrada antes da primeira rodada e ja virou ritual da casa.

const PRECO_rastelo := 6124
const GORJETA_rastelo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_rastelo)
	comprada = true

static func gorjeta_rastelo() -> int:
	return GORJETA_rastelo if comprada else 0
