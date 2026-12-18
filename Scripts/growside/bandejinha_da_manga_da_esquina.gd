class_name BandejinhaDaMangaDaEsquina
extends RefCounted

## Fatia 3164: a bandejinha da manga da esquina de lata recortada servia a amostra doce da fruta na beira da banca e a visita que provou da bandejinha da manga voltou com a duzia da casa e cada visita rendia prata

const PRECO_BANDEJINHAMANGA := 8341
const GORJETA_BANDEJINHAMANGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJINHAMANGA)
	comprada = true

static func gorjeta_bandejinhamanga() -> int:
	return GORJETA_BANDEJINHAMANGA if comprada else 0
