class_name CatracaDeEntradaDoPonto
extends RefCounted

## Fatia 3949: Catraca de Entrada do Ponto, A catraca de entrada do ponto controlava os passageiros da linha..

const PRECO_CATRACA_ENTRADA := 9612
const GORJETA_CATRACA_ENTRADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_ENTRADA)
	comprada = true

static func gorjeta_catraca_entrada() -> int:
	return GORJETA_CATRACA_ENTRADA if comprada else 0
