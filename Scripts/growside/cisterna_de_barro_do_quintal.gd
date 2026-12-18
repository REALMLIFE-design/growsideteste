class_name CisternaDeBarroDoQuintal
extends RefCounted

## Fatia 1966: a cisterna de barro do quintal guardava a chuva da estacao pra rega da horta e a visita que buscava agua na cisterna de barro do quintal regava as mudas no fim da tarde e cada visita rendia prata

const PRECO_CISTERNABARRO := 4747
const GORJETA_CISTERNABARRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CISTERNABARRO)
	comprada = true

static func gorjeta_cisternabarro() -> int:
	return GORJETA_CISTERNABARRO if comprada else 0
