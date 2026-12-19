class_name CabideDoFundoDoPonto
extends RefCounted

## Fatia 2007: o cabide do fundo do ponto guardou o paletó do fregues apressado com o gancho de cortiça e a visita que pendurou no cabide do fundo do ponto comeu tranquilo sem segurar o casaco e cada visita rendia prata

const PRECO_CABIDEFUNDO := 4870
const GORJETA_CABIDEFUNDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CABIDEFUNDO)
	comprada = true

static func gorjeta_cabidefundo() -> int:
	return GORJETA_CABIDEFUNDO if comprada else 0
