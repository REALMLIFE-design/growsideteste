class_name CuiaDeSorte
extends RefCounted

const PRECO_CUIA_DE_SORTE := 2278
const GORJETA_CUIA_DE_SORTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUIA_DE_SORTE)
	comprada = true

static func gorjeta_cuia_de_sorte() -> int:
	return GORJETA_CUIA_DE_SORTE if comprada else 0
