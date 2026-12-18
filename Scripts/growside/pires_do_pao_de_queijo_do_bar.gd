class_name PiresDoPaoDeQueijoDoBar
extends RefCounted

## Fatia 2978: o pires do pao de queijo do bar florido da dona era servido quentinho com o café da tarde e a visita que acabou o pires do pao de queijo pediu a receita pra dona rindo e cada visita rendia prata

const PRECO_PIRESPAODEQUEIJO := 7783
const GORJETA_PIRESPAODEQUEIJO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIRESPAODEQUEIJO)
	comprada = true

static func gorjeta_pirespaodequeijo() -> int:
	return GORJETA_PIRESPAODEQUEIJO if comprada else 0
