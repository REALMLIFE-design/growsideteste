class_name JornalDaEsquina
extends RefCounted

## Fatia 1619: o jornal da esquina circulava de mão em mão na banca do coreto e a visita que lia o jornal na esquina comentava a manchete com a roda inteira e cada visita rendia prata

const PRECO_jornal := 3706
const GORJETA_jornal := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jornal)
	comprada = true

static func gorjeta_jornal() -> int:
	return GORJETA_jornal if comprada else 0
