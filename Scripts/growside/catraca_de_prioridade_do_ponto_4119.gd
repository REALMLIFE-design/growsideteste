class_name CatracaDePrioridadeDoPontoLote4119
extends RefCounted

## Fatia 4119: Catraca de Prioridade do Ponto, O catraca de prioridade do ponto foi adicionado ao jogo..

const PRECO_CATRACA_DE_PRIORIDADE_DO_PONTO := 9782
const GORJETA_CATRACA_DE_PRIORIDADE_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_DE_PRIORIDADE_DO_PONTO)
	comprada = true

static func gorjeta_catraca_de_prioridade_do_ponto() -> int:
	return GORJETA_CATRACA_DE_PRIORIDADE_DO_PONTO if comprada else 0
