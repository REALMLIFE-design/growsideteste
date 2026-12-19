class_name VitaminaDeAbacateDoPonto
extends RefCounted

## Fatia 1922: a vitamina de abacate do ponto batia no liquidificador da tarde com açúcar e limão e a visita que provava a vitamina de abacate do ponto pedia a segunda antes da conta e cada visita rendia prata

const PRECO_vitaminaabacate := 4615
const GORJETA_vitaminaabacate := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vitaminaabacate)
	comprada = true

static func gorjeta_vitaminaabacate() -> int:
	return GORJETA_vitaminaabacate if comprada else 0
