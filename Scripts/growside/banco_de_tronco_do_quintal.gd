class_name BancoDeTroncoDoQuintal
extends RefCounted

## Fatia 1296: o banco de tronco de aroeira em volta da árvore do quintal sentava a roda da tarde inteira e ninguém ficava de pé e cada visita rendia prata

const PRECO_BANCO := 2737
const GORJETA_BANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCO)
	comprada = true

static func gorjeta_banco() -> int:
	return GORJETA_BANCO if comprada else 0
