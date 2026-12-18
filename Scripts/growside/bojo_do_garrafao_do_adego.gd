class_name BojoDoGarrafaoDoAdego
extends RefCounted

## Fatia 3345: O bojo redondo do garrafa-o do adego, barriga de vidro onde a gelada repousa ate a hora.

const PRECO_BOJOGARRAFAO := 8884
const GORJETA_BOJOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOJOGARRAFAO)
	comprada = true

static func gorjeta_bojogarrafao() -> int:
	return GORJETA_BOJOGARRAFAO if comprada else 0
