class_name SinoDaBicicletaDaEsquina
extends RefCounted

## Fatia 1914: o sino da bicicleta da esquina anunciava a chegada na curva do mercado e a molecada que ouvia o sino da bicicleta da esquina já corria pra ver a encomenda e cada visita rendia prata

const PRECO_sinobicicleta := 4591
const GORJETA_sinobicicleta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sinobicicleta)
	comprada = true

static func gorjeta_sinobicicleta() -> int:
	return GORJETA_sinobicicleta if comprada else 0
