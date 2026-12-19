class_name CatracaDePassagemDoPonto
extends RefCounted

## Fatia 3939: Catraca de Passagem do Ponto, A catraca de passagem do ponto controlava a entrada dos passageiros..

const PRECO_CATRACA_PASSAGEM := 9602
const GORJETA_CATRACA_PASSAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_PASSAGEM)
	comprada = true

static func gorjeta_catraca_passagem() -> int:
	return GORJETA_CATRACA_PASSAGEM if comprada else 0
