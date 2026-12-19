class_name FeiraDaManhaDaEsquina
extends RefCounted

## Fatia 2829: a feira da manha da esquina montava as lonas antes do sol nascido e a visita que chegava na feira da manha levava o melão do primeiro caminhão e cada visita rendia prata

const PRECO_FEIRAMANHA := 7336
const GORJETA_FEIRAMANHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIRAMANHA)
	comprada = true

static func gorjeta_feiramanha() -> int:
	return GORJETA_FEIRAMANHA if comprada else 0
