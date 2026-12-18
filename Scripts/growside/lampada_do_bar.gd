class_name LampadaDoBar
extends RefCounted

## Fatia 2708: a lampada amarela do bar deixava a mesa com cara de fim de noite e a visita que sentava debaixo dela puxava a conversa longa e cada visita rendia prata

const PRECO_LAMPADA := 6973
const GORJETA_LAMPADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPADA)
	comprada = true

static func gorjeta_lampada() -> int:
	return GORJETA_LAMPADA if comprada else 0
