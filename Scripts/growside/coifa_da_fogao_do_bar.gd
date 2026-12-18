class_name CoifaDaFogaoDoBar
extends RefCounted

## Fatia 2043: a coifa do fogao do bar sumiu com a fumaça do refresco da cozinha com o metal engordurado de sempre e o cozinheiro que ligou a coifa do fogao do bar e cada visita rendia prata

const PRECO_COIFAFOGAO := 4978
const GORJETA_COIFAFOGAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COIFAFOGAO)
	comprada = true

static func gorjeta_coifafogao() -> int:
	return GORJETA_COIFAFOGAO if comprada else 0
