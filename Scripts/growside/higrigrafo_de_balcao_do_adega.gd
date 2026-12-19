class_name HigrigrafoDeBalcaoDoAdega
extends RefCounted

## Fatia 3775: Higrigrafo de Balcao da Adega, O higrigrafo de balcao da adega monitorava a umidade do atendimento..

const PRECO_UMIDADE := 9438
const GORJETA_UMIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE)
	comprada = true

static func gorjeta_umidade() -> int:
	return GORJETA_UMIDADE if comprada else 0
