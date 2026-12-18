class_name ChaleDoQuintal
extends RefCounted

## Fatia 1831: o chalé do quintal guardava as ferramentas da casa no canto do fundo e a visita que entrava no chalé do quintal saía com a cavadeira emprestada e cada visita rendia prata

const PRECO_chale := 4342
const GORJETA_chale := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chale)
	comprada = true

static func gorjeta_chale() -> int:
	return GORJETA_chale if comprada else 0
