class_name CatracaDeEmbarqueDoPontoLote4079
extends RefCounted

## Fatia 4079: Catraca de Embarque do Ponto, O catraca de embarque do ponto foi adicionado ao jogo..

const PRECO_CATRACA_DE_EMBARQUE_DO_PONTO := 9742
const GORJETA_CATRACA_DE_EMBARQUE_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_DE_EMBARQUE_DO_PONTO)
	comprada = true

static func gorjeta_catraca_de_embarque_do_ponto() -> int:
	return GORJETA_CATRACA_DE_EMBARQUE_DO_PONTO if comprada else 0
