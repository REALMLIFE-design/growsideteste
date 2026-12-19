class_name HigrigrafoDeParedeDoAdega
extends RefCounted

## Fatia 3745: Higrigrafo de Parede da Adega, O higrigrafo de parede da adega monitorava a umidade do salao..

const PRECO_UMIDADE := 9408
const GORJETA_UMIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE)
	comprada = true

static func gorjeta_umidade() -> int:
	return GORJETA_UMIDADE if comprada else 0
