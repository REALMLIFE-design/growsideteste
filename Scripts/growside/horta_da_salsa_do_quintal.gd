class_name HortaDaSalsaDoQuintal
extends RefCounted

## Fatia 2831: a horta da salsa do quintal cheirava de longe depois do regador da manha e a visita que colhia o maço da salsa da horta levava o tempero do almoço de domingo e cada visita rendia prata

const PRECO_HORTASALSA := 7342
const GORJETA_HORTASALSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORTASALSA)
	comprada = true

static func gorjeta_hortasalsa() -> int:
	return GORJETA_HORTASALSA if comprada else 0
