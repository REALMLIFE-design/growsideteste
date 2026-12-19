class_name TapeteDaLinhaDoPonto
extends RefCounted

## Fatia 2927: o tapete da linha do ponto de borracha furada ficava no degrau da van e a visita que limpou a bota no tapete da linha subiu limpinho pro banco da frente e cada visita rendia prata

const PRECO_TAPETELINHA := 7630
const GORJETA_TAPETELINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETELINHA)
	comprada = true

static func gorjeta_tapetelinha() -> int:
	return GORJETA_TAPETELINHA if comprada else 0
