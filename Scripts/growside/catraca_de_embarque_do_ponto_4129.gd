class_name CatracaDeEmbarqueDoPontoLote4129
extends RefCounted

## Fatia 4129: Catraca de Embarque do Ponto, O catraca de embarque do ponto foi adicionado ao jogo..

const PRECO_CATRACA_DE_EMBARQUE_DO_PONTO_4129 := 9792
const GORJETA_CATRACA_DE_EMBARQUE_DO_PONTO_4129 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_DE_EMBARQUE_DO_PONTO_4129)
	comprada = true

static func gorjeta_catraca_de_embarque_do_ponto_4129() -> int:
	return GORJETA_CATRACA_DE_EMBARQUE_DO_PONTO_4129 if comprada else 0
