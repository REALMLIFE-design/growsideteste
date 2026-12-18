class_name EtiquetaDoBarrilDoAdego
extends RefCounted

## Fatia 3190: etiqueta escrita a mao que diz o dia em que o barril foi aberto

const PRECO_ETIQUETABARRIL := 8419
const GORJETA_ETIQUETABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ETIQUETABARRIL)
	comprada = true

static func gorjeta_etiquetabarril() -> int:
	return GORJETA_ETIQUETABARRIL if comprada else 0
