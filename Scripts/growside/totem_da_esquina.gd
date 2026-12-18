class_name TotemDaEsquina
extends RefCounted

## Fatia 1749: o totem da esquina apontava a rua certa pro forasteiro perdido e o forasteiro que lia o totem da esquina agradecia com uma moeda de sorte e cada visita rendia prata

const PRECO_totem := 4096
const GORJETA_totem := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_totem)
	comprada = true

static func gorjeta_totem() -> int:
	return GORJETA_totem if comprada else 0
