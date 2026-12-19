class_name BalancaDaBananaDaEsquina
extends RefCounted

## Fatia 2869: a balanca da banana da esquina pesava o cacho no prato de ferro com o peso de latão e a visita que conferia o peso da banana na balanca levava a banana de ponta e cada visita rendia prata

const PRECO_BALANCABANANA := 7456
const GORJETA_BALANCABANANA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCABANANA)
	comprada = true

static func gorjeta_balancabanana() -> int:
	return GORJETA_BALANCABANANA if comprada else 0
