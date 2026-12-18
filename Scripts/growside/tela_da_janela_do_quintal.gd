class_name TelaDaJanelaDoQuintal
extends RefCounted

## Fatia 2211: a tela da janela do quintal afastou o pernilongo da noite e cada visita rendia prata

const PRECO_TELAJANELA := 5482
const GORJETA_TELAJANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TELAJANELA)
	comprada = true

static func gorjeta_telajanela() -> int:
	return GORJETA_TELAJANELA if comprada else 0
