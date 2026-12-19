class_name PlaquinhaDoOnibusDoPonto
extends RefCounted

## Fatia 2797: a plaquinha do onibus do ponto pintada a mao pela dona do ponto anunciava a linha da serra e a visita que conferia a plaquinha sabia a hora do onibus de cabeça e cada visita rendia prata

const PRECO_PLAQUINHA := 7240
const GORJETA_PLAQUINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLAQUINHA)
	comprada = true

static func gorjeta_plaquinha() -> int:
	return GORJETA_PLAQUINHA if comprada else 0
