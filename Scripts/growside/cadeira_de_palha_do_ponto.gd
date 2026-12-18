class_name CadeiraDePalhaDoPonto
extends RefCounted

## Fatia 1982: a cadeira de palha do ponto cedia o peso do fregues com o estalo trançado de sempre e a visita que sentou na cadeira de palha do ponto ficou pro cafe da sobremesa e cada visita rendia prata

const PRECO_CADEIRAPALHA := 4795
const GORJETA_CADEIRAPALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADEIRAPALHA)
	comprada = true

static func gorjeta_cadeirapalha() -> int:
	return GORJETA_CADEIRAPALHA if comprada else 0
