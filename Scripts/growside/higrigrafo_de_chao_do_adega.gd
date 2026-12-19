class_name HigrigrafoDeChaoDoAdega
extends RefCounted

## Fatia 3765: Higrigrafo de Chao da Adega, O higrigrafo de chao da adega monitorava a umidade do ambiente..

const PRECO_UMIDADE := 9428
const GORJETA_UMIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE)
	comprada = true

static func gorjeta_umidade() -> int:
	return GORJETA_UMIDADE if comprada else 0
