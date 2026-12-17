class_name SeteDeOurosDaSorte
extends RefCounted

const PRECO_SETE_DE_OUROS := 2218
const GORJETA_SETE_DE_OUROS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SETE_DE_OUROS)
	comprada = true

static func gorjeta_sete_de_ouros() -> int:
	return GORJETA_SETE_DE_OUROS if comprada else 0
