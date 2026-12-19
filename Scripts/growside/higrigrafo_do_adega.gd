class_name HigrigrafoDoAdega
extends RefCounted

## Fatia 3735: Higrigrafo da Adega, O higrigrafo da adega registrava a umidade do ar no salao..

const PRECO_UMIDADE := 9398
const GORJETA_UMIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE)
	comprada = true

static func gorjeta_umidade() -> int:
	return GORJETA_UMIDADE if comprada else 0
