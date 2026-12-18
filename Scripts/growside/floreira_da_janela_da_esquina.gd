class_name FloreiraDaJanelaDaEsquina
extends RefCounted

## Fatia 1499: a floreira na janela da esquina coloria a casa da dona e a visita que passava debaixo da floreira recebia o cheiro da begônia de brinde e cada visita rendia prata

const PRECO_floreria := 3346
const GORJETA_floreria := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_floreria)
	comprada = true

static func gorjeta_floreria() -> int:
	return GORJETA_floreria if comprada else 0
