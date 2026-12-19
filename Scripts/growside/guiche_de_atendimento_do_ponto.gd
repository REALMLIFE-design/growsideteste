class_name GuicheDeAtendimentoDoPonto
extends RefCounted

## Fatia 3909: Guiche de Atendimento do Ponto, O guiche de atendimento do ponto orientava os passageiros da linha..

const PRECO_ATENDIMENTO_PONTO := 9572
const GORJETA_ATENDIMENTO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ATENDIMENTO_PONTO)
	comprada = true

static func gorjeta_atendimento_ponto() -> int:
	return GORJETA_ATENDIMENTO_PONTO if comprada else 0
