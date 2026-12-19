class_name CatracaDeEmbarqueDoPontoLote4019
extends RefCounted

## Fatia 4019: Catraca de Embarque do Ponto, A catraca de embarque do ponto organizava a fila da linha..

const PRECO_CATRACA_EMBARQUE_4019 := 9682
const GORJETA_CATRACA_EMBARQUE_4019 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_EMBARQUE_4019)
	comprada = true

static func gorjeta_catraca_embarque_4019() -> int:
	return GORJETA_CATRACA_EMBARQUE_4019 if comprada else 0
