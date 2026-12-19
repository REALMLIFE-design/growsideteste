class_name CatracaDeEmbarqueDoPontoLote4049
extends RefCounted

## Fatia 4049: Catraca de Embarque do Ponto, A catraca de embarque do ponto organizava a fila da linha..

const PRECO_CATRACA_EMBARQUE_4049 := 9712
const GORJETA_CATRACA_EMBARQUE_4049 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_EMBARQUE_4049)
	comprada = true

static func gorjeta_catraca_embarque_4049() -> int:
	return GORJETA_CATRACA_EMBARQUE_4049 if comprada else 0
