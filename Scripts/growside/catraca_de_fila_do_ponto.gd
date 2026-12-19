class_name CatracaDeFilaDoPonto
extends RefCounted

## Fatia 3979: Catraca de Fila do Ponto, A catraca de fila do ponto organizava os passageiros da linha..

const PRECO_CATRACA_FILA := 9642
const GORJETA_CATRACA_FILA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_FILA)
	comprada = true

static func gorjeta_catraca_fila() -> int:
	return GORJETA_CATRACA_FILA if comprada else 0
