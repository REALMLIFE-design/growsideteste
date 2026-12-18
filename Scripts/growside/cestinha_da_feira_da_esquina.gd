class_name CestinhaDaFeiraDaEsquina
extends RefCounted

## Fatia 2884: a cestinha da feira da esquina de palha leve carregava a feira da semana da vizinha e a visita que emprestava a cestinha da feira recebia de volta com o bolo da dona e cada visita rendia prata

const PRECO_CESTINHAFEIRA := 7501
const GORJETA_CESTINHAFEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTINHAFEIRA)
	comprada = true

static func gorjeta_cestinhafeira() -> int:
	return GORJETA_CESTINHAFEIRA if comprada else 0
