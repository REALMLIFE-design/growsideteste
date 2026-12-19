class_name CatracaDeEmbarqueDoPontoLote4059
extends RefCounted

## Fatia 4059: Catraca de Embarque do Ponto, A catraca de embarque do ponto organizava a fila da linha..

const PRECO_CATRACA_EMBARQUE_4059 := 9722
const GORJETA_CATRACA_EMBARQUE_4059 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_EMBARQUE_4059)
	comprada = true

static func gorjeta_catraca_embarque_4059() -> int:
	return GORJETA_CATRACA_EMBARQUE_4059 if comprada else 0
