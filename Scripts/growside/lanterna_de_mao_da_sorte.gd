class_name LanternaDeMaoDaSorte
extends RefCounted

const PRECO_LANTERNA_DE_MAO := 2506
const GORJETA_LANTERNA_DE_MAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LANTERNA_DE_MAO)
	comprada = true

static func gorjeta_sorte() -> int:
	return GORJETA_LANTERNA_DE_MAO if comprada else 0
