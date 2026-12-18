class_name CaramanchaoDoQuintal
extends RefCounted

## Fatia 1351: o caramanchão de ripa coberto de trepadeira no quintal era a sombra do almoço de domingo e a visita que sentava embaixo dele não queria mais ir embora e cada visita rendia prata

const PRECO_CARAMANHAO := 2902
const GORJETA_CARAMANHAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARAMANHAO)
	comprada = true

static func gorjeta_caramanhao() -> int:
	return GORJETA_CARAMANHAO if comprada else 0
