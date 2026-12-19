class_name BandejaDeDocesDaEsquina
extends RefCounted

## Fatia 3423: Bandeja de doces, a bandeja de doces na esquina chamava criança e velhinho para o docinho da tarde.

const PRECO_BANDEJADEDOCES := 9086
const GORJETA_BANDEJADEDOCES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJADEDOCES)
	comprada = true

static func gorjeta_bandejadedoces() -> int:
	return GORJETA_BANDEJADEDOCES if comprada else 0
