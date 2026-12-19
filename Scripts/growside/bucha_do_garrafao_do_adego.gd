class_name BuchaDoGarrafaoDoAdego
extends RefCounted

## Fatia 3390: A bucha de cortica do garrafao, que segura o gas na pressao e estoura cantando quando o adego tira.

const PRECO_BUCHAGARRAFAO := 9019
const GORJETA_BUCHAGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BUCHAGARRAFAO)
	comprada = true

static func gorjeta_buchagarrafao() -> int:
	return GORJETA_BUCHAGARRAFAO if comprada else 0
