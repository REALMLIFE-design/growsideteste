class_name MachadoDoQuintal
extends RefCounted

## Fatia 2666: o machado do quintal que rachava a lenha do fogao de domingo, golpe certeiro do seu Lino

const PRECO_MACHADO := 6847
const GORJETA_MACHADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MACHADO)
	comprada = true

static func gorjeta_machado() -> int:
	return GORJETA_MACHADO if comprada else 0
