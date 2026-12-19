class_name CofreDeTampinhaDoBar
extends RefCounted

## Fatia 1338: o cofre de lata embaixo do balcão do bar guardava as tampinhas da semana e a visita que quebrava o cofre no sábado pagava a rodada com a troca e cada visita rendia prata

const PRECO_COFRE := 2863
const GORJETA_COFRE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COFRE)
	comprada = true

static func gorjeta_cofre() -> int:
	return GORJETA_COFRE if comprada else 0
