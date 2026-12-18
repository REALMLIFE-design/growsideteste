class_name SacolaDeFeiraDaAdega
extends RefCounted

## Fatia 2215: a sacola de feira da adega carregou a compra da semana e cada visita rendia prata

const PRECO_SACFEIRA := 5494
const GORJETA_SACFEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACFEIRA)
	comprada = true

static func gorjeta_sacfeira() -> int:
	return GORJETA_SACFEIRA if comprada else 0
