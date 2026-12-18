class_name MoringaDeCafeDoAdego
extends RefCounted

## Fatia 2835: a moringa de cafe do adego esquentava no fogão do fundo desde a madrugada e a visita que servia o cafe da moringa acordava com o cheiro do cafe da casa e cada visita rendia prata

const PRECO_MORINGACAFE := 7354
const GORJETA_MORINGACAFE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MORINGACAFE)
	comprada = true

static func gorjeta_moringacafe() -> int:
	return GORJETA_MORINGACAFE if comprada else 0
