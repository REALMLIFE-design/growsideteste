class_name RasteloDeVasosDoQuintal
extends RefCounted

## Fatia 3772: Rastelo de Vasos do Quintal, O rastelo de vasos do quintal nivelava a base dos vasos de planta..

const PRECO_VASOS := 9435
const GORJETA_VASOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VASOS)
	comprada = true

static func gorjeta_vasos() -> int:
	return GORJETA_VASOS if comprada else 0
