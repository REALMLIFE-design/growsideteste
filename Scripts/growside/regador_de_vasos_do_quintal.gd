class_name RegadorDeVasosDoQuintal
extends RefCounted

## Fatia 3842: Regador de Vasos do Quintal, O regador de vasos do quintal molhava os vasos de planta da dona..

const PRECO_VASOS := 9505
const GORJETA_VASOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VASOS)
	comprada = true

static func gorjeta_vasos() -> int:
	return GORJETA_VASOS if comprada else 0
