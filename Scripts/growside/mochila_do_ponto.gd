class_name MochilaDoPonto
extends RefCounted

## Fatia 2167: a mochila do ponto carregava a reserva da banca no bolso de sempre e cada visita rendia prata

const PRECO_MOCHILA := 5350
const GORJETA_MOCHILA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOCHILA)
	comprada = true

static func gorjeta_mochila() -> int:
	return GORJETA_MOCHILA if comprada else 0
