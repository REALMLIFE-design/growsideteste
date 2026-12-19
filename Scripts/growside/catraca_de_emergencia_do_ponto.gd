class_name CatracaDeEmergenciaDoPonto
extends RefCounted

## Fatia 3999: Catraca de Emergencia do Ponto, A catraca de emergencia do ponto controlava a saida dos passageiros..

const PRECO_CATRACA_EMERGENCIA := 9662
const GORJETA_CATRACA_EMERGENCIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_EMERGENCIA)
	comprada = true

static func gorjeta_catraca_emergencia() -> int:
	return GORJETA_CATRACA_EMERGENCIA if comprada else 0
