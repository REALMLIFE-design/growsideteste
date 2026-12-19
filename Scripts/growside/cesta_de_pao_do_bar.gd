class_name CestaDePaoDoBar
extends RefCounted

## Fatia 2793: a cesta de pao do bar chegava da padaria de manha com o pao quente e a visita que pegava o pao da cesta levava a manteiga da cuiaba junto e cada visita rendia prata

const PRECO_CESTAPAO := 7228
const GORJETA_CESTAPAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTAPAO)
	comprada = true

static func gorjeta_cestapao() -> int:
	return GORJETA_CESTAPAO if comprada else 0
