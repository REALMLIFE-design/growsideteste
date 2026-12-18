class_name QueijoMinasDaAdega
extends RefCounted

## Fatia 1890: o queijo minas da adega descansava no pano de prato da bancada e o fregues que cortava o queijo minas da adega pedia o café do meio da manhã pra acompanhar e cada visita rendia prata

const PRECO_queijominas := 4519
const GORJETA_queijominas := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_queijominas)
	comprada = true

static func gorjeta_queijominas() -> int:
	return GORJETA_queijominas if comprada else 0
