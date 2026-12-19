class_name MoringaDoAdego
extends RefCounted

## Fatia 2805: a moringa do adego de barro gelava a agua na sombra da parede e a visita que bebia o golinho da moringa levava o frescor do barro e cada visita rendia prata

const PRECO_MORINGA := 7264
const GORJETA_MORINGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MORINGA)
	comprada = true

static func gorjeta_moringa() -> int:
	return GORJETA_MORINGA if comprada else 0
