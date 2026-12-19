class_name CestaDaBergamotaDaEsquina
extends RefCounted

## Fatia 3134: a cesta da bergamota da esquina de vime torcido apresentou os frutos gomos na vitrine do frio e a visita que escolheu da cesta da bergamota levou o doce da semana pra casa e cada visita rendia prata

const PRECO_CESTABERGAMOTA := 8251
const GORJETA_CESTABERGAMOTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTABERGAMOTA)
	comprada = true

static func gorjeta_cestabergamota() -> int:
	return GORJETA_CESTABERGAMOTA if comprada else 0
