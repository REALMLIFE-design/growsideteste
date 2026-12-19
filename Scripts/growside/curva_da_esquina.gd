class_name CurvaDaEsquina
extends RefCounted

## Fatia 1719: a curva da esquina exigia a buzina do carroço do leite e a visita que ouvia a curva da esquina acordava já sabendo a hora e cada visita rendia prata

const PRECO_curva := 4006
const GORJETA_curva := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_curva)
	comprada = true

static func gorjeta_curva() -> int:
	return GORJETA_curva if comprada else 0
