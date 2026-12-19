class_name ControleDeFilaDoPonto
extends RefCounted

## Fatia 3776: Controle de Fila do Ponto, O controle de fila do ponto de venda organizava a espera dos passageiros..

const PRECO_FILA := 9439
const GORJETA_FILA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FILA)
	comprada = true

static func gorjeta_fila() -> int:
	return GORJETA_FILA if comprada else 0
