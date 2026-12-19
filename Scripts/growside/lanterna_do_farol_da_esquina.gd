class_name LanternaDoFarolDaEsquina
extends RefCounted

## Fatia 3438: Lanterna do farol, a lanterna do farol na esquina iluminava a rua a noite e guiava a visita em casa.

const PRECO_LANTERNA := 9101
const GORJETA_LANTERNA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LANTERNA)
	comprada = true

static func gorjeta_lanterna() -> int:
	return GORJETA_LANTERNA if comprada else 0
