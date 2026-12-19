class_name HidrometroDaEsquina
extends RefCounted

## Fatia 2739: o hidrometro da esquina girava escondido atras da grade e o leiturinho que anotava o giro conversava com a visita que levava o recadinho da conta e cada visita rendia prata

const PRECO_HIDROMETRO := 7066
const GORJETA_HIDROMETRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HIDROMETRO)
	comprada = true

static func gorjeta_hidrometro() -> int:
	return GORJETA_HIDROMETRO if comprada else 0
