class_name DamaDeOurosDaSorte
extends RefCounted

const PRECO_DAMA_DE_OUROS := 2248
const GORJETA_DAMA_DE_OUROS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DAMA_DE_OUROS)
	comprada = true

static func gorjeta_dama_de_ouros() -> int:
	return GORJETA_DAMA_DE_OUROS if comprada else 0
