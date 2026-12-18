class_name TelevisaoDeTuboDoPonto
extends RefCounted

## Fatia 2397: TV de tubo chiar no ponto e cada visita rendia prata

const PRECO_tv := 6040
const GORJETA_tv := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tv)
	comprada = true

static func gorjeta_tv() -> int:
	return GORJETA_tv if comprada else 0
