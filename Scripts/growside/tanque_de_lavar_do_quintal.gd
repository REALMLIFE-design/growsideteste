class_name TanqueDeLavarDoQuintal
extends RefCounted

## Fatia 1321: o tanque de cimento no canto do quintal lavava a roupa da semana com sabão de barra e a visita que chegava com a camisa suja saia emprestando uma limpa e cada visita rendia prata

const PRECO_TANQUE := 2812
const GORJETA_TANQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TANQUE)
	comprada = true

static func gorjeta_tanque() -> int:
	return GORJETA_TANQUE if comprada else 0
