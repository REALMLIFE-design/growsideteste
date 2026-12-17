class_name AvalistaDoSeguro
extends RefCounted

const PRECO_AVALISTA := 2026
const GORJETA_AVALISTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AVALISTA)
	comprada = true

static func gorjeta_avalista() -> int:
	return GORJETA_AVALISTA if comprada else 0
