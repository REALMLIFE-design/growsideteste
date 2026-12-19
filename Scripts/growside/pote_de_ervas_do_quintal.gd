class_name PoteDeErvasDoQuintal
extends RefCounted

## Fatia 3574: Pote de Ervas do Quintal, O pote de ervas do quintal perfumava o cha da dona antes da roda de samba..

const PRECO_ERVAS := 9237
const GORJETA_ERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVAS)
	comprada = true

static func gorjeta_ervas() -> int:
	return GORJETA_ERVAS if comprada else 0
