class_name GuicheDeRetornoDoPontoLote4104
extends RefCounted

## Fatia 4104: Guiche de Retorno do Ponto, O guiche de retorno do ponto foi adicionado ao jogo..

const PRECO_GUICHE_DE_RETORNO_DO_PONTO := 9767
const GORJETA_GUICHE_DE_RETORNO_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_DE_RETORNO_DO_PONTO)
	comprada = true

static func gorjeta_guiche_de_retorno_do_ponto() -> int:
	return GORJETA_GUICHE_DE_RETORNO_DO_PONTO if comprada else 0
