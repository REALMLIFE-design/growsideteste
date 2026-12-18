class_name SarjetaDaEsquina
extends RefCounted

## Fatia 1679: a sarjeta da esquina encaixava o meio-fio da calçada nova e a visita que pisava na sarjeta da esquina atravessava a rua no passo firme e cada visita rendia prata

const PRECO_sarjeta := 3886
const GORJETA_sarjeta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sarjeta)
	comprada = true

static func gorjeta_sarjeta() -> int:
	return GORJETA_sarjeta if comprada else 0
