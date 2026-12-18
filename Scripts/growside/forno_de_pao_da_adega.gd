class_name FornoDePãoDaAdega
extends RefCounted

## Fatia 1465: o forno de barro da adega assava o pão da manhã e a visita que chegava com o forno aberto recebia a ponta do pão quente de presente e cada visita rendia prata

const PRECO_fornopao := 3244
const GORJETA_fornopao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fornopao)
	comprada = true

static func gorjeta_fornopao() -> int:
	return GORJETA_fornopao if comprada else 0
