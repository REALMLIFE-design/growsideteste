class_name GuicheDeSaidaDoPontoLote4164
extends RefCounted

## Fatia 4164: Guiche de Saida do Ponto, O guiche de saida do ponto foi adicionado ao jogo..

const PRECO_GUICHE_DE_SAIDA_DO_PONTO := 9827
const GORJETA_GUICHE_DE_SAIDA_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_DE_SAIDA_DO_PONTO)
	comprada = true

static func gorjeta_guiche_de_saida_do_ponto() -> int:
	return GORJETA_GUICHE_DE_SAIDA_DO_PONTO if comprada else 0
