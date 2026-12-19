class_name VimeDoGarrafaoDoAdego
extends RefCounted

## Fatia 3370: O vime trançado que veste o garrafa-o do adego, casaco de fibra que protege o vidro antigo.

const PRECO_VIMEGARRAFAO := 8959
const GORJETA_VIMEGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VIMEGARRAFAO)
	comprada = true

static func gorjeta_vimegarrafao() -> int:
	return GORJETA_VIMEGARRAFAO if comprada else 0
