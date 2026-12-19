class_name JarraDeAguaDoQuintal
extends RefCounted

## Fatia 1986: a jarra de agua do quintal esperava na mesa da cozinha com a frescura do pote de barro e a visita que bebeu da jarra de agua do quintal pediu a receita da limonada e cada visita rendia prata

const PRECO_JARRAAGUA := 4807
const GORJETA_JARRAAGUA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARRAAGUA)
	comprada = true

static func gorjeta_jarraagua() -> int:
	return GORJETA_JARRAAGUA if comprada else 0
