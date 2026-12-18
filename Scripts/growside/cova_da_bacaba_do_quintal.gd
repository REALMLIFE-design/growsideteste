class_name CovaDaBacabaDoQuintal
extends RefCounted

## Fatia 3346: Cova da bacabeira no quintal, palmeira fina que promete vinho de fruta roxa pra festa de sao joao.

const PRECO_COVABACABA := 8887
const GORJETA_COVABACABA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABACABA)
	comprada = true

static func gorjeta_covabacaba() -> int:
	return GORJETA_COVABACABA if comprada else 0
