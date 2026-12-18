class_name CaixoteDaJabuticabaDaEsquina
extends RefCounted

## Fatia 3119: o caixote da jabuticaba da esquina encheu a boca da banca de bolinha preta da semana e a visita que colheu da jabuticaba do caixote sujou os dedos roxos de feliz e cada visita rendia prata

const PRECO_CAIXOTEJABUTICABA := 8206
const GORJETA_CAIXOTEJABUTICABA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEJABUTICABA)
	comprada = true

static func gorjeta_caixotejabuticaba() -> int:
	return GORJETA_CAIXOTEJABUTICABA if comprada else 0
