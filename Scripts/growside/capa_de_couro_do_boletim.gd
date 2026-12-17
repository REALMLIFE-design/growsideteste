class_name CapaDeCouroDoBoletim
extends RefCounted

const PRECO_CAPA_DE_COURO := 1975
const GORJETA_CAPA_DE_COURO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAPA_DE_COURO)
	comprada = true

static func gorjeta_capa_de_couro() -> int:
	return GORJETA_CAPA_DE_COURO if comprada else 0
