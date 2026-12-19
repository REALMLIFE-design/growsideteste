class_name GuicheDeEmbarqueDoPontoLote4084
extends RefCounted

## Fatia 4084: Guiche de Embarque do Ponto, O guiche de embarque do ponto foi adicionado ao jogo..

const PRECO_GUICHE_DE_EMBARQUE_DO_PONTO := 9747
const GORJETA_GUICHE_DE_EMBARQUE_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_DE_EMBARQUE_DO_PONTO)
	comprada = true

static func gorjeta_guiche_de_embarque_do_ponto() -> int:
	return GORJETA_GUICHE_DE_EMBARQUE_DO_PONTO if comprada else 0
