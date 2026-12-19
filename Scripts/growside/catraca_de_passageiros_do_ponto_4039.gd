class_name CatracaDePassageirosDoPontoLote4039
extends RefCounted

## Fatia 4039: Catraca de Passageiros do Ponto, A catraca de passageiros do ponto organizava a fila da linha..

const PRECO_CATRACA_PASSAGEIROS_4039 := 9702
const GORJETA_CATRACA_PASSAGEIROS_4039 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_PASSAGEIROS_4039)
	comprada = true

static func gorjeta_catraca_passageiros_4039() -> int:
	return GORJETA_CATRACA_PASSAGEIROS_4039 if comprada else 0
