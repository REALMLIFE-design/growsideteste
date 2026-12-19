class_name VitrolaDoBar
extends RefCounted

## Fatia 1528: a vitrola de disco no canto do bar tocava o saudade da noite e a visita que pedia a música ficava até o disco acabar e cada visita rendia prata

const PRECO_vitrola := 3433
const GORJETA_vitrola := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vitrola)
	comprada = true

static func gorjeta_vitrola() -> int:
	return GORJETA_vitrola if comprada else 0
