class_name BarricaDoAdego
extends RefCounted

## Fatia 2795: a barrica do adego de meio barril guardava a cachaça do alambique do primo e a visita que provava da barrica levava o ardido gostoso da goela e cada visita rendia prata

const PRECO_BARRICA := 7234
const GORJETA_BARRICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRICA)
	comprada = true

static func gorjeta_barrica() -> int:
	return GORJETA_BARRICA if comprada else 0
