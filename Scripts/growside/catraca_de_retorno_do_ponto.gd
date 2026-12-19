class_name CatracaDeRetornoDoPonto
extends RefCounted

## Fatia 3954: Catraca de Retorno do Ponto, A catraca de retorno do ponto controlava a saida dos passageiros..

const PRECO_CATRACA_RETORNO := 9617
const GORJETA_CATRACA_RETORNO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_RETORNO)
	comprada = true

static func gorjeta_catraca_retorno() -> int:
	return GORJETA_CATRACA_RETORNO if comprada else 0
