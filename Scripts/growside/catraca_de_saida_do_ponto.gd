class_name CatracaDeSaidaDoPonto
extends RefCounted

## Fatia 3944: Catraca de Saida do Ponto, A catraca de saida do ponto controlava a saida dos passageiros..

const PRECO_CATRACA_SAIDA := 9607
const GORJETA_CATRACA_SAIDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_SAIDA)
	comprada = true

static func gorjeta_catraca_saida() -> int:
	return GORJETA_CATRACA_SAIDA if comprada else 0
