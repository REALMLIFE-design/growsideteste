class_name PetisqueiraDeMadeiraDoBar
extends RefCounted

## Fatia 2773: a petisqueira de madeira do bar servia a tripinha de queijo com pimenta e a visita que dividia a petisqueira na mesa de bar levava a receita do petisco e cada visita rendia prata

const PRECO_PETISQUEIRA := 7168
const GORJETA_PETISQUEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PETISQUEIRA)
	comprada = true

static func gorjeta_petisqueira() -> int:
	return GORJETA_PETISQUEIRA if comprada else 0
