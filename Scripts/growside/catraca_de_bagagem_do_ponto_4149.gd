class_name CatracaDeBagagemDoPontoLote4149
extends RefCounted

## Fatia 4149: Catraca de Bagagem do Ponto, O catraca de bagagem do ponto foi adicionado ao jogo..

const PRECO_CATRACA_DE_BAGAGEM_DO_PONTO := 9812
const GORJETA_CATRACA_DE_BAGAGEM_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_DE_BAGAGEM_DO_PONTO)
	comprada = true

static func gorjeta_catraca_de_bagagem_do_ponto() -> int:
	return GORJETA_CATRACA_DE_BAGAGEM_DO_PONTO if comprada else 0
