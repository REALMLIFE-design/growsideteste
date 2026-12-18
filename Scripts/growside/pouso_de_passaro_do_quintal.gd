class_name PousoDePassaroDoQuintal
extends RefCounted

## Fatia 2311: pouso de passaro que cantava o dia inteiro e cada visita rendia prata

const PRECO_POUSOPASSARO := 5782
const GORJETA_POUSOPASSARO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POUSOPASSARO)
	comprada = true

static func gorjeta_pousopassaro() -> int:
	return GORJETA_POUSOPASSARO if comprada else 0
