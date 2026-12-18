class_name BalancaDePratosDaAdega
extends RefCounted

## Fatia 1970: a balanca de pratos da adega pesava a louça da encomenda com o clique do ferro e o fregues que conferia na balanca de pratos da adega levava a dúzia certa sem reclamar e cada visita rendia prata

const PRECO_BALANCAPRATOS := 4759
const GORJETA_BALANCAPRATOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCAPRATOS)
	comprada = true

static func gorjeta_balancapratos() -> int:
	return GORJETA_BALANCAPRATOS if comprada else 0
