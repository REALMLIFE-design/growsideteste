class_name PufeDoPonto
extends RefCounted

## Fatia 2337: pufe na entrada do ponto acomodava a visita cansada e cada visita rendia prata

const PRECO_PUFE := 5860
const GORJETA_PUFE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PUFE)
	comprada = true

static func gorjeta_pufe() -> int:
	return GORJETA_PUFE if comprada else 0
