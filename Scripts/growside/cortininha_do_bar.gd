class_name CortininhaDoBar
extends RefCounted

## Fatia 1293: a cortininha de renda na janela do bar deixava entrar a luz da tarde em pedaços e a visita sentava no feixe de luz e pedia a última e cada visita rendia prata

const PRECO_CORTININHA := 2728
const GORJETA_CORTININHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTININHA)
	comprada = true

static func gorjeta_cortininha() -> int:
	return GORJETA_CORTININHA if comprada else 0
