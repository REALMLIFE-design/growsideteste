class_name CaixaDeLivrosDoPonto
extends RefCounted

## Fatia 2712: a caixa de livros do ponto emprestava o romance da semana e a visita que levava o volume voltava com a resenha e cada visita rendia prata

const PRECO_CAIXALIVROS := 6985
const GORJETA_CAIXALIVROS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXALIVROS)
	comprada = true

static func gorjeta_caixalivros() -> int:
	return GORJETA_CAIXALIVROS if comprada else 0
