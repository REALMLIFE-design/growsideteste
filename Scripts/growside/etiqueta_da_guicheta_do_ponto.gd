class_name EtiquetaDaGuichetaDoPonto
extends RefCounted

## Fatia 3362: A etiqueta amarela na guicheta do ponto, avisando a linha nova em letra de forma do dono.

const PRECO_ETIQUETAGUICHETA := 8935
const GORJETA_ETIQUETAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ETIQUETAGUICHETA)
	comprada = true

static func gorjeta_etiquetaguicheta() -> int:
	return GORJETA_ETIQUETAGUICHETA if comprada else 0
