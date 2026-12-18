class_name CovaDoCajuDoQuintal
extends RefCounted

## Fatia 3396: A cova do cajueiro no quintal, fruta de pedra que o Nino chupa e o caroco guarda pra replantar.

const PRECO_COVACAJU := 9037
const GORJETA_COVACAJU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACAJU)
	comprada = true

static func gorjeta_covacaju() -> int:
	return GORJETA_COVACAJU if comprada else 0
