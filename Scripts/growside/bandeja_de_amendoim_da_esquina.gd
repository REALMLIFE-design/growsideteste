class_name BandejaDeAmendoimDaEsquina
extends RefCounted

## Fatia 1964: a bandeja de amendoim da esquina circulava entre as mesas do largo com o casquinha de sempre e a turma que beliscava a bandeja de amendoim da esquina ficava na conversa ate o sol cair e cada visita rendia prata

const PRECO_BANDEJAAMENDOIM := 4741
const GORJETA_BANDEJAAMENDOIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJAAMENDOIM)
	comprada = true

static func gorjeta_bandejaamendoim() -> int:
	return GORJETA_BANDEJAAMENDOIM if comprada else 0
