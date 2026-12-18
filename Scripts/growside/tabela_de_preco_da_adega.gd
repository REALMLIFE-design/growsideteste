class_name TabelaDePrecoDaAdega
extends RefCounted

## Fatia 2640: a tabela de preco da adega escrita a lapis na porta, atualizada quando a ceva subia e comentada por todos

const PRECO_TABELAPRECO := 6769
const GORJETA_TABELAPRECO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABELAPRECO)
	comprada = true

static func gorjeta_tabelapreco() -> int:
	return GORJETA_TABELAPRECO if comprada else 0
