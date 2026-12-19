class_name CatracaDePassageirosDoPontoLote4139
extends RefCounted

## Fatia 4139: Catraca de Passageiros do Ponto, O catraca de passageiros do ponto foi adicionado ao jogo..

const PRECO_CATRACA_DE_PASSAGEIROS_DO_PONTO_4139 := 9802
const GORJETA_CATRACA_DE_PASSAGEIROS_DO_PONTO_4139 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_DE_PASSAGEIROS_DO_PONTO_4139)
	comprada = true

static func gorjeta_catraca_de_passageiros_do_ponto_4139() -> int:
	return GORJETA_CATRACA_DE_PASSAGEIROS_DO_PONTO_4139 if comprada else 0
