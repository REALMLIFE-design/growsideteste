class_name CacimbaDaEsquina
extends RefCounted

## Fatia 1509: a cacimba da esquina abastecia a vila inteira de água boa e a visita que puxava a corda da cacimba subia o balde cheio e oferecia pra quem passava e cada visita rendia prata

const PRECO_cacimba := 3376
const GORJETA_cacimba := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cacimba)
	comprada = true

static func gorjeta_cacimba() -> int:
	return GORJETA_cacimba if comprada else 0
