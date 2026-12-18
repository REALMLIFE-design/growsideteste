class_name BalancaDoQueijoDaEsquina
extends RefCounted

## Fatia 2879: a balanca do queijo da esquina pesava a peça no prato de ferro do balcao da feira e a visita que cortava o queijo na balanca levava a casquinha da borda e cada visita rendia prata

const PRECO_BALANCAQUEIJO := 7486
const GORJETA_BALANCAQUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCAQUEIJO)
	comprada = true

static func gorjeta_balancaqueijo() -> int:
	return GORJETA_BALANCAQUEIJO if comprada else 0
