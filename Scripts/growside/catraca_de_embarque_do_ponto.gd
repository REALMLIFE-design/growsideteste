class_name CatracaDeEmbarqueDoPonto
extends RefCounted

## Fatia 3929: Catraca de Embarque do Ponto, A catraca de embarque do ponto controlava a entrada dos passageiros..

const PRECO_CATRACA_EMBARQUE := 9592
const GORJETA_CATRACA_EMBARQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_EMBARQUE)
	comprada = true

static func gorjeta_catraca_embarque() -> int:
	return GORJETA_CATRACA_EMBARQUE if comprada else 0
