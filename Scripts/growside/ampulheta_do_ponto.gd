class_name AmpulhetaDoPonto
extends RefCounted

## Fatia 3448: Ampulheta, a ampulheta no ponto marcava o tempo da conversa e o horario da visita.

const PRECO_AMPULHETA := 9111
const GORJETA_AMPULHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AMPULHETA)
	comprada = true

static func gorjeta_ampulheta() -> int:
	return GORJETA_AMPULHETA if comprada else 0
