class_name AbridorDeGarrafasDoBar
extends RefCounted

## Fatia 3643: Abridor de Garrafas do Bar, O abridor de garrafas do bar abria a bebida da visita sem esforco..

const PRECO_ABRE := 9306
const GORJETA_ABRE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABRE)
	comprada = true

static func gorjeta_abre() -> int:
	return GORJETA_ABRE if comprada else 0
