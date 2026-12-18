class_name TorneiraDaVarandaDoAdego
extends RefCounted

## Fatia 2740: a torneira da varanda do adego pingava no balde de folha de flandres e a visita que lavava as maos na varanda levava o cheiro do sabao de coco e cada visita rendia prata

const PRECO_TORNEIRADAVARANDA := 7069
const GORJETA_TORNEIRADAVARANDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORNEIRADAVARANDA)
	comprada = true

static func gorjeta_torneiradavaranda() -> int:
	return GORJETA_TORNEIRADAVARANDA if comprada else 0
