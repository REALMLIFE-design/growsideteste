class_name HigrigrafoDeTetoDoAdega
extends RefCounted

## Fatia 3755: Higrigrafo de Teto da Adega, O higrigrafo de teto da adega monitorava a umidade do ar no salao..

const PRECO_UMIDADE := 9418
const GORJETA_UMIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE)
	comprada = true

static func gorjeta_umidade() -> int:
	return GORJETA_UMIDADE if comprada else 0
