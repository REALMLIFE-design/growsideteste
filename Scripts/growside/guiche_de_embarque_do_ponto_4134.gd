class_name GuicheDeEmbarqueDoPontoLote4134
extends RefCounted

## Fatia 4134: Guiche de Embarque do Ponto, O guiche de embarque do ponto foi adicionado ao jogo..

const PRECO_GUICHE_DE_EMBARQUE_DO_PONTO_4134 := 9797
const GORJETA_GUICHE_DE_EMBARQUE_DO_PONTO_4134 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_DE_EMBARQUE_DO_PONTO_4134)
	comprada = true

static func gorjeta_guiche_de_embarque_do_ponto_4134() -> int:
	return GORJETA_GUICHE_DE_EMBARQUE_DO_PONTO_4134 if comprada else 0
