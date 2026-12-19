class_name GuicheDePrioridadeDoPonto
extends RefCounted

## Fatia 3994: Guiche de Prioridade do Ponto, O guiche de prioridade do ponto organizava as passagens da linha..

const PRECO_GUICHE_PRIORIDADE := 9657
const GORJETA_GUICHE_PRIORIDADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_PRIORIDADE)
	comprada = true

static func gorjeta_guiche_prioridade() -> int:
	return GORJETA_GUICHE_PRIORIDADE if comprada else 0
