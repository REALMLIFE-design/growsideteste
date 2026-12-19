class_name CatracaDeRetornoDoPontoLote4029
extends RefCounted

## Fatia 4029: Catraca de Retorno do Ponto, A catraca de retorno do ponto organizava a fila da linha..

const PRECO_CATRACA_RETORNO_4029 := 9692
const GORJETA_CATRACA_RETORNO_4029 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_RETORNO_4029)
	comprada = true

static func gorjeta_catraca_retorno_4029() -> int:
	return GORJETA_CATRACA_RETORNO_4029 if comprada else 0
