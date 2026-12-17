class_name GuardaCostasDoChefao
extends RefCounted

const PRECO_GUARDA_COSTAS := 2152
const GORJETA_GUARDA_COSTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUARDA_COSTAS)
	comprada = true

static func gorjeta_guarda_costas() -> int:
	return GORJETA_GUARDA_COSTAS if comprada else 0
