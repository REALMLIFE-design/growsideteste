class_name PredioBaixoDaEsquina
extends RefCounted

## Fatia 2674: o predio baixo da esquina de muro pintado de amarelo, termometro da vila sobre a hora do trafego

const PRECO_PREDBAIXO := 6871
const GORJETA_PREDBAIXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PREDBAIXO)
	comprada = true

static func gorjeta_predbaixo() -> int:
	return GORJETA_PREDBAIXO if comprada else 0
