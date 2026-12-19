class_name HigrigrafoDePortaDoAdega
extends RefCounted

## Fatia 3805: Higrigrafo de Porta da Adega, O higrigrafo de porta da adega monitorava a umidade do salao..

const PRECO_UMIDADE := 9468
const GORJETA_UMIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE)
	comprada = true

static func gorjeta_umidade() -> int:
	return GORJETA_UMIDADE if comprada else 0
