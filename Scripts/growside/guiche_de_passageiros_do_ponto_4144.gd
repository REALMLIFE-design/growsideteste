class_name GuicheDePassageirosDoPontoLote4144
extends RefCounted

## Fatia 4144: Guiche de Passageiros do Ponto, O guiche de passageiros do ponto foi adicionado ao jogo..

const PRECO_GUICHE_DE_PASSAGEIROS_DO_PONTO_4144 := 9807
const GORJETA_GUICHE_DE_PASSAGEIROS_DO_PONTO_4144 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_DE_PASSAGEIROS_DO_PONTO_4144)
	comprada = true

static func gorjeta_guiche_de_passageiros_do_ponto_4144() -> int:
	return GORJETA_GUICHE_DE_PASSAGEIROS_DO_PONTO_4144 if comprada else 0
