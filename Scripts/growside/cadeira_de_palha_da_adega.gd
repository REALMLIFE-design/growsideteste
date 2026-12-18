class_name CadeiraDePalhaDaAdega
extends RefCounted

## Fatia 2195: a cadeira de palha da adega esperava o dono na entrada e cada visita rendia prata

const PRECO_CADEIRAPALHA := 5434
const GORJETA_CADEIRAPALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADEIRAPALHA)
	comprada = true

static func gorjeta_cadeirapalha() -> int:
	return GORJETA_CADEIRAPALHA if comprada else 0
