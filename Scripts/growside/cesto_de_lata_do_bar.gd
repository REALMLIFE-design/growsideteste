class_name CestoDeLataDoBar
extends RefCounted

## Fatia 1308: o cesto de lata galvanizado no canto do bar recolhia as tampinhas de gelada e a visita que acertava a tampinha no cesto ganhava aplauso da roda e cada visita rendia prata

const PRECO_CESTO := 2773
const GORJETA_CESTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTO)
	comprada = true

static func gorjeta_cesto() -> int:
	return GORJETA_CESTO if comprada else 0
