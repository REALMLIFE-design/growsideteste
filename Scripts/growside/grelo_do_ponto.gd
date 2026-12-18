class_name GreloDoPonto
extends RefCounted

## Fatia 2362: grelo da horta no prato do ponto e cada visita rendia prata

const PRECO_GRELO := 5935
const GORJETA_GRELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GRELO)
	comprada = true

static func gorjeta_grelo() -> int:
	return GORJETA_GRELO if comprada else 0
