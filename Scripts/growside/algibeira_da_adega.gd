class_name AlgibeiraDaAdega
extends RefCounted

## Fatia 1485: a algibeira pregada na parede da adega guardava o troco do freguês fiel e a visita que espiava a algibeira via as moedas da semana amontoadas e cada visita rendia prata

const PRECO_algibeira := 3304
const GORJETA_algibeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_algibeira)
	comprada = true

static func gorjeta_algibeira() -> int:
	return GORJETA_algibeira if comprada else 0
