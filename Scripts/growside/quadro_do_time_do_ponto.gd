class_name QuadroDoTimeDoPonto
extends RefCounted

## Fatia 1282: o quadro com a foto do time da vila de 1985 na parede do ponto puxava história antiga e a visita contava o gol que viu e não saia mais e cada visita rendia prata

const PRECO_QUADRO := 2695
const GORJETA_QUADRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUADRO)
	comprada = true

static func gorjeta_quadro() -> int:
	return GORJETA_QUADRO if comprada else 0
