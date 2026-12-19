class_name CadeiraDaEsperaDoPonto
extends RefCounted

## Fatia 2257: cadeira da espera onde o fregues descansava e cada visita rendia prata

const PRECO_CADEIRAESP := 5620
const GORJETA_CADEIRAESP := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADEIRAESP)
	comprada = true

static func gorjeta_cadeiraesp() -> int:
	return GORJETA_CADEIRAESP if comprada else 0
