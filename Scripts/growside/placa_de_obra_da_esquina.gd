class_name PlacaDeObraDaEsquina
extends RefCounted

## Fatia 2439: A placa de obra da reforma que nunca acabou, assinada por todo mundo que passou pela esquina desde entao.

const PRECO_placaobra := 6166
const GORJETA_placaobra := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_placaobra)
	comprada = true

static func gorjeta_placaobra() -> int:
	return GORJETA_placaobra if comprada else 0
