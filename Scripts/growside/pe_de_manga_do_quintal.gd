class_name PeDeMangaDoQuintal
extends RefCounted

const PRECO_PE_DE_MANGA := 1615
const GORJETA_PE_DE_MANGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PE_DE_MANGA)
	comprada = true

static func gorjeta_pe_de_manga() -> int:
	return GORJETA_PE_DE_MANGA if comprada else 0
