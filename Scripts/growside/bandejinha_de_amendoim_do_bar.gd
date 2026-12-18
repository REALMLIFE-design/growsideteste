class_name BandejinhaDeAmendoimDoBar
extends RefCounted

## Fatia 2908: a bandejinha de amendoim do bar de lata cincelada rodava a mesa na mao do dono e a visita que tirou da bandejinha de amendoim tirou conversa junto e cada visita rendia prata

const PRECO_BANDEJINHAMENDOIM := 7573
const GORJETA_BANDEJINHAMENDOIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJINHAMENDOIM)
	comprada = true

static func gorjeta_bandejinhamendoim() -> int:
	return GORJETA_BANDEJINHAMENDOIM if comprada else 0
