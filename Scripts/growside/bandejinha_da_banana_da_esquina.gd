class_name BandejinhaDaBananaDaEsquina
extends RefCounted

## Fatia 3124: a bandejinha da banana da esquina de lata esmaltada mostrava a amostra doce da banca no toldo da tarde e a visita que provou da bandejinha da banana voltou pra comprar o cacho e cada visita rendia prata

const PRECO_BANDEJINHABANANA := 8221
const GORJETA_BANDEJINHABANANA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJINHABANANA)
	comprada = true

static func gorjeta_bandejinhabanana() -> int:
	return GORJETA_BANDEJINHABANANA if comprada else 0
