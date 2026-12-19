class_name CatracaDePassageirosDoPontoLote4089
extends RefCounted

## Fatia 4089: Catraca de Passageiros do Ponto, O catraca de passageiros do ponto foi adicionado ao jogo..

const PRECO_CATRACA_DE_PASSAGEIROS_DO_PONTO := 9752
const GORJETA_CATRACA_DE_PASSAGEIROS_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_DE_PASSAGEIROS_DO_PONTO)
	comprada = true

static func gorjeta_catraca_de_passageiros_do_ponto() -> int:
	return GORJETA_CATRACA_DE_PASSAGEIROS_DO_PONTO if comprada else 0
