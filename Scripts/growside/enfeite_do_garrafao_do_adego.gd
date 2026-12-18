class_name EnfeiteDoGarrafaoDoAdego
extends RefCounted

## Fatia 3360: Um lacinho de sisal no pescoco do garrafa-o do adego, enfeite de festa que nunca foi tirado.

const PRECO_ENFEITEGARRAFAO := 8929
const GORJETA_ENFEITEGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENFEITEGARRAFAO)
	comprada = true

static func gorjeta_enfeitegarrafao() -> int:
	return GORJETA_ENFEITEGARRAFAO if comprada else 0
