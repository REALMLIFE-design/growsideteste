class_name LousaDoAvisoDoPonto
extends RefCounted

## Fatia 2832: a lousa do aviso do ponto anunciava a linha nova com o giz branco da semana e a visita que lia a lousa do aviso era a primeira a subir no onibus da linha nova e cada visita rendia prata

const PRECO_LOUSAAVISO := 7345
const GORJETA_LOUSAAVISO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUSAAVISO)
	comprada = true

static func gorjeta_lousaaviso() -> int:
	return GORJETA_LOUSAAVISO if comprada else 0
