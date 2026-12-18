class_name CaixaDePapelDePresenteDoPonto
extends RefCounted

## Fatia 1557: a caixa de papel de presente do ponto embrulhava a lembrança do aniversário e a visita que saía com o pacote voltava no próximo aniversário e cada visita rendia prata

const PRECO_papelpresente := 3520
const GORJETA_papelpresente := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_papelpresente)
	comprada = true

static func gorjeta_papelpresente() -> int:
	return GORJETA_papelpresente if comprada else 0
