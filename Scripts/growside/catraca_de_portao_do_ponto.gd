class_name CatracaDePortaoDoPonto
extends RefCounted

## Fatia 3869: Catraca de Portao do Ponto, A catraca de portao do ponto controlava a passagem dos passageiros..

const PRECO_CATRACA := 9532
const GORJETA_CATRACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA)
	comprada = true

static func gorjeta_catraca() -> int:
	return GORJETA_CATRACA if comprada else 0
