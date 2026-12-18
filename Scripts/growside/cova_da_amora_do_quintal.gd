class_name CovaDaAmoraDoQuintal
extends RefCounted

## Fatia 3241: amoreira do quintal que mancha o caminho de roxo na safra

const PRECO_COVAAMORA := 8572
const GORJETA_COVAAMORA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAAMORA)
	comprada = true

static func gorjeta_covaamora() -> int:
	return GORJETA_COVAAMORA if comprada else 0
