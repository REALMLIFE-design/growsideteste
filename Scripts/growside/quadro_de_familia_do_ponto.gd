class_name QuadroDeFamiliaDoPonto
extends RefCounted

## Fatia 2372: Quadro de familia na parede do ponto e cada visita rendia prata

const PRECO_quadfam := 5965
const GORJETA_quadfam := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_quadfam)
	comprada = true

static func gorjeta_quadfam() -> int:
	return GORJETA_quadfam if comprada else 0
