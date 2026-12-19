class_name CovaDaPinhaDoQuintal
extends RefCounted

## Fatia 3256: pinha do quintal que abre sozinha quando ta no ponto

const PRECO_COVAPINHA := 8617
const GORJETA_COVAPINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPINHA)
	comprada = true

static func gorjeta_covapinha() -> int:
	return GORJETA_COVAPINHA if comprada else 0
