class_name BalcaoDeMadeiraPintadoDoPonto
extends RefCounted

## Fatia 1872: o balcão de madeira pintado do ponto ganhava demão nova de tinta a cada ano e a visita que apoiava o cotovelo no balcão de madeira pintado do ponto já vinha com a conversa pronta e cada visita rendia prata

const PRECO_balcaopintado := 4465
const GORJETA_balcaopintado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balcaopintado)
	comprada = true

static func gorjeta_balcaopintado() -> int:
	return GORJETA_balcaopintado if comprada else 0
