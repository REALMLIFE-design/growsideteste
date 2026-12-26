class_name GuicheDeAtendimentoDoPontoLote4154
extends RefCounted

## Fatia 4154: Guiche de Atendimento do Ponto, O guiche de atendimento do ponto foi adicionado ao jogo..

const PRECO_GUICHE_DE_ATENDIMENTO_DO_PONTO := 9817
const GORJETA_GUICHE_DE_ATENDIMENTO_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_DE_ATENDIMENTO_DO_PONTO)
	comprada = true

static func gorjeta_guiche_de_atendimento_do_ponto() -> int:
	return GORJETA_GUICHE_DE_ATENDIMENTO_DO_PONTO if comprada else 0
