class_name RolhaDeCorticaDaAdega
extends RefCounted

## Fatia 1910: a rolha de cortiça da adega estalava na abertura da garrafa reserva e o fregues que cheirava a rolha de cortiça da adega aprovava a safra antes do primeiro gole e cada visita rendia prata

const PRECO_rolhacortica := 4579
const GORJETA_rolhacortica := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_rolhacortica)
	comprada = true

static func gorjeta_rolhacortica() -> int:
	return GORJETA_rolhacortica if comprada else 0
