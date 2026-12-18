class_name VaralNovoDoQuintal
extends RefCounted

## Fatia 2636: o varal novo do quintal com arame liso, estende roupa sem marcar e ainda balanca no vento da tarde

const PRECO_VARALNOVO := 6757
const GORJETA_VARALNOVO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARALNOVO)
	comprada = true

static func gorjeta_varalnovo() -> int:
	return GORJETA_VARALNOVO if comprada else 0
