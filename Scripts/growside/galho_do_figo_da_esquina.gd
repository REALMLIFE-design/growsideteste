class_name GalhoDoFigoDaEsquina
extends RefCounted

## Fatia 3399: O galho torto do figo, que estica pra rua e serve de varal improvisado pra toalha da feiranta.

const PRECO_GALHOFIGO := 9046
const GORJETA_GALHOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GALHOFIGO)
	comprada = true

static func gorjeta_galhofigo() -> int:
	return GORJETA_GALHOFIGO if comprada else 0
