class_name LadeiraDaEsquina
extends RefCounted

## Fatia 1709: a ladeira da esquina descia pro antigo mercado da cidade e a visita que rolava a ladeira da esquina de bicicleta chegava primeiro em tudo e cada visita rendia prata

const PRECO_ladeira := 3976
const GORJETA_ladeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ladeira)
	comprada = true

static func gorjeta_ladeira() -> int:
	return GORJETA_ladeira if comprada else 0
