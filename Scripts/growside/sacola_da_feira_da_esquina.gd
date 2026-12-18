class_name SacolaDaFeiraDaEsquina
extends RefCounted

## Fatia 2864: a sacola da feira da esquina de palha tecida carregava a semana da casa inteira e a visita que esquecia a sacola da feira na banca recebia de volta com a fruta intacta e cada visita rendia prata

const PRECO_SACOLA := 7441
const GORJETA_SACOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOLA)
	comprada = true

static func gorjeta_sacola() -> int:
	return GORJETA_SACOLA if comprada else 0
