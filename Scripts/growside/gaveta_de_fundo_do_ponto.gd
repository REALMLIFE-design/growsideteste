class_name GavetaDeFundoDoPonto
extends RefCounted

## Fatia 2612: gaveta do fundo que guarda o caderninho de fiado antigo

const PRECO_GAVETAFUNDO := 6685
const GORJETA_GAVETAFUNDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVETAFUNDO)
	comprada = true

static func gorjeta_gavetafundo() -> int:
	return GORJETA_GAVETAFUNDO if comprada else 0
