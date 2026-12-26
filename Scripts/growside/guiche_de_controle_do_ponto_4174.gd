class_name GuicheDeControleDoPontoLote4174
extends RefCounted

## Fatia 4174: Guiche de Controle do Ponto, O guiche de controle do ponto foi adicionado ao jogo..

const PRECO_GUICHE_DE_CONTROLE_DO_PONTO := 9837
const GORJETA_GUICHE_DE_CONTROLE_DO_PONTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_DE_CONTROLE_DO_PONTO)
	comprada = true

static func gorjeta_guiche_de_controle_do_ponto() -> int:
	return GORJETA_GUICHE_DE_CONTROLE_DO_PONTO if comprada else 0
