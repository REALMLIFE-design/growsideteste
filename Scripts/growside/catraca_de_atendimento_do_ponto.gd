class_name CatracaDeAtendimentoDoPonto
extends RefCounted

## Fatia 3969: Catraca de Atendimento do Ponto, A catraca de atendimento do ponto organizava a fila da linha..

const PRECO_CATRACA_ATENDIMENTO := 9632
const GORJETA_CATRACA_ATENDIMENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_ATENDIMENTO)
	comprada = true

static func gorjeta_catraca_atendimento() -> int:
	return GORJETA_CATRACA_ATENDIMENTO if comprada else 0
