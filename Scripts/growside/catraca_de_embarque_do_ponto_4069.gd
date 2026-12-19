class_name CatracaDeEmbarqueDoPontoLote4069
extends RefCounted

## Fatia 4069: Catraca de Embarque do Ponto, A catraca de embarque do ponto organizava a fila da linha..

const PRECO_CATRACA_EMBARQUE_4069 := 9732
const GORJETA_CATRACA_EMBARQUE_4069 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_EMBARQUE_4069)
	comprada = true

static func gorjeta_catraca_embarque_4069() -> int:
	return GORJETA_CATRACA_EMBARQUE_4069 if comprada else 0
