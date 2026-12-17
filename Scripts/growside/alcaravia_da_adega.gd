class_name AlcaraviaDaAdega
extends RefCounted

const PRECO_ALCARAVIA := 2167
const GORJETA_ALCARAVIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALCARAVIA)
	comprada = true

static func gorjeta_alcaravia() -> int:
	return GORJETA_ALCARAVIA if comprada else 0
