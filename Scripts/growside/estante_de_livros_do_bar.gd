class_name EstanteDeLivrosDoBar
extends RefCounted

## Fatia 3633: Estante de Livros do Bar, A estante de livros do bar entretetinha a visita enquanto esperava o pedido..

const PRECO_LIVROS := 9296
const GORJETA_LIVROS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIVROS)
	comprada = true

static func gorjeta_livros() -> int:
	return GORJETA_LIVROS if comprada else 0
