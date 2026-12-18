class_name BalancaDeMaoDaEsquina
extends RefCounted

## Fatia 2759: a balanca de mao da esquina pesava a banana da feira com o prato de latão e a visita que conferia o peso da duzia levava a banana de banda e cada visita rendia prata

const PRECO_BALANCA := 7126
const GORJETA_BALANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCA)
	comprada = true

static func gorjeta_balanca() -> int:
	return GORJETA_BALANCA if comprada else 0
