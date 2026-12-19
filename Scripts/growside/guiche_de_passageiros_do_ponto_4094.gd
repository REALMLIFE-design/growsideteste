class_name GuicheDePassageirosDoPontoLote4094
extends RefCounted

## Fatia 4094: Guiche de Passageiros do Ponto, O guiche de passageiros do ponto foi adicionado ao jogo..

const PRECO_GUICHE_DE_PASSAGEIROS_DO_PONTO := 9757
const GORJETA_GUICHE_DE_PASSAGEIROS_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_DE_PASSAGEIROS_DO_PONTO)
	comprada = true

static func gorjeta_guiche_de_passageiros_do_ponto() -> int:
	return GORJETA_GUICHE_DE_PASSAGEIROS_DO_PONTO if comprada else 0
