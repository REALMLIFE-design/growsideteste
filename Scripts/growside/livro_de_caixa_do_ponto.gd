class_name LivroDeCaixaDoPonto
extends RefCounted

## Fatia 1562: o livro de caixa do ponto anotava o movimento da semana e a visita que via a caneta anotando confiava no preço da casa e cada visita rendia prata

const PRECO_livrocaixa := 3535
const GORJETA_livrocaixa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_livrocaixa)
	comprada = true

static func gorjeta_livrocaixa() -> int:
	return GORJETA_livrocaixa if comprada else 0
