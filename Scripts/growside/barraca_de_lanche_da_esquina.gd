class_name BarracaDeLancheDaEsquina
extends RefCounted

## Fatia 2204: a barraca de lanche da esquina montava o toldo na hora do rush e cada visita rendia prata

const PRECO_BARRALANCHE := 5461
const GORJETA_BARRALANCHE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BARRALANCHE)
	comprada = true

static func gorjeta_barralanche() -> int:
	return GORJETA_BARRALANCHE if comprada else 0
