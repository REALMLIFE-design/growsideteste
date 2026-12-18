class_name CovaDaGoiabaDoQuintal
extends RefCounted

## Fatia 3231: goiaba do quintal que cai na rede e rende doce na panela

const PRECO_COVAGOIABA := 8542
const GORJETA_COVAGOIABA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAGOIABA)
	comprada = true

static func gorjeta_covagoiaba() -> int:
	return GORJETA_COVAGOIABA if comprada else 0
