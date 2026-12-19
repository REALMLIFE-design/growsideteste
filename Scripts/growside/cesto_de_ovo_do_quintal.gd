class_name CestoDeOvoDoQuintal
extends RefCounted

## Fatia 3428: Cesto de ovo, o cesto de ovo no quintal guardava os ovos da galinha e acordava o cafe da manha.

const PRECO_CESTADEOVO := 9091
const GORJETA_CESTADEOVO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTADEOVO)
	comprada = true

static func gorjeta_cestadeovo() -> int:
	return GORJETA_CESTADEOVO if comprada else 0
