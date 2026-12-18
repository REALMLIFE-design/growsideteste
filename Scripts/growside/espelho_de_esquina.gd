class_name EspelhoDeEsquina
extends RefCounted

## Fatia 2394: Espelho convexo de esquina vigiando a rua e cada visita rendia prata

const PRECO_espeesq := 6031
const GORJETA_espeesq := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_espeesq)
	comprada = true

static func gorjeta_espeesq() -> int:
	return GORJETA_espeesq if comprada else 0
