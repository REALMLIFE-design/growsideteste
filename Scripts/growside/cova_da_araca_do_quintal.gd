class_name CovaDaAracaDoQuintal
extends RefCounted

## Fatia 3341: Cova da araca no quintal, fruta do mato de casca dura que doce por dentro quando amadurece.

const PRECO_COVAARACA := 8872
const GORJETA_COVAARACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAARACA)
	comprada = true

static func gorjeta_covaaraca() -> int:
	return GORJETA_COVAARACA if comprada else 0
