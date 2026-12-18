class_name CaixaDeLaranjaDaAdega
extends RefCounted

## Fatia 1960: a caixa de laranja da adega cheirava o pomar da feira na entrada da loja e o fregues que levava a caixa de laranja da adega espremia o suco de domingo em casa e cada visita rendia prata

const PRECO_CAIXALARANJA := 4729
const GORJETA_CAIXALARANJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXALARANJA)
	comprada = true

static func gorjeta_caixalaranja() -> int:
	return GORJETA_CAIXALARANJA if comprada else 0
