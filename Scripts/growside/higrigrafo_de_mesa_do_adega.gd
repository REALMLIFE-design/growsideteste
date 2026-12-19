class_name HigrigrafoDeMesaDoAdega
extends RefCounted

## Fatia 3795: Higrigrafo de Mesa da Adega, O higrigrafo de mesa da adega monitorava a umidade do ambiente..

const PRECO_UMIDADE := 9458
const GORJETA_UMIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_UMIDADE)
	comprada = true

static func gorjeta_umidade() -> int:
	return GORJETA_UMIDADE if comprada else 0
