class_name RevistaDoPonto
extends RefCounted

## Fatia 1662: a revista do ponto circulava a semana na banca da porta da loja e a visita que folheava a revista do ponto atrasava a compra no fofoca da capa e cada visita rendia prata

const PRECO_revista := 3835
const GORJETA_revista := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_revista)
	comprada = true

static func gorjeta_revista() -> int:
	return GORJETA_revista if comprada else 0
