class_name GuicheDeFilaDoPonto
extends RefCounted

## Fatia 3984: Guiche de Fila do Ponto, O guiche de fila do ponto organizava as passagens da linha..

const PRECO_GUICHE_FILA := 9647
const GORJETA_GUICHE_FILA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_FILA)
	comprada = true

static func gorjeta_guiche_fila() -> int:
	return GORJETA_GUICHE_FILA if comprada else 0
