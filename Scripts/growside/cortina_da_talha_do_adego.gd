class_name CortinaDaTalhaDoAdego
extends RefCounted

## Fatia 3150: a cortina da talha do adego de pano de saca cobriu a talha grande do fundo do balcao e a visita que ergueu a cortina da talha descobriu a reserva antiga da casa e cada visita rendia prata

const PRECO_CORTINATALHA := 8299
const GORJETA_CORTINATALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTINATALHA)
	comprada = true

static func gorjeta_cortinatalha() -> int:
	return GORJETA_CORTINATALHA if comprada else 0
