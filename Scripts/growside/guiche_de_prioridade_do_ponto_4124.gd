class_name GuicheDePrioridadeDoPontoLote4124
extends RefCounted

## Fatia 4124: Guiche de Prioridade do Ponto, O guiche de prioridade do ponto foi adicionado ao jogo..

const PRECO_GUICHE_DE_PRIORIDADE_DO_PONTO := 9787
const GORJETA_GUICHE_DE_PRIORIDADE_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_DE_PRIORIDADE_DO_PONTO)
	comprada = true

static func gorjeta_guiche_de_prioridade_do_ponto() -> int:
	return GORJETA_GUICHE_DE_PRIORIDADE_DO_PONTO if comprada else 0
