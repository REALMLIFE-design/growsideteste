class_name TamancoDaAdega
extends RefCounted

const PRECO_TAMANCO := 1978
const GORJETA_TAMANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMANCO)
	comprada = true

static func gorjeta_tamanco() -> int:
	return GORJETA_TAMANCO if comprada else 0
