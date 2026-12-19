class_name HigrigrafoDeGuicheDoAdega
extends RefCounted

## Fatia 3785: Higrigrafo de Guiche da Adega, O higrigrafo de guiche da adega monitorava a umidade do atendimento..

const PRECO_UMIDADE := 9448
const GORJETA_UMIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE)
	comprada = true

static func gorjeta_umidade() -> int:
	return GORJETA_UMIDADE if comprada else 0
