class_name SinetaDoBalcaoDoPonto
extends RefCounted

## Fatia 2022: a sineta do balcao do ponto tocou na entrada do fregues com o badalo limpo de sempre e a visita que chamou a sineta do balcao do ponto e cada visita rendia prata

const PRECO_SINETABALCAO := 4915
const GORJETA_SINETABALCAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SINETABALCAO)
	comprada = true

static func gorjeta_sinetabalcao() -> int:
	return GORJETA_SINETABALCAO if comprada else 0
