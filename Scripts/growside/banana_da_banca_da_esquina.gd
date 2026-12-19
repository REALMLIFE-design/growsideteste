class_name BananaDaBancaDaEsquina
extends RefCounted

## Fatia 3429: Banana da banca, a banana da banca da esquina madurava ao sol e virava suco de banana da tarde.

const PRECO_BANANABANCA := 9092
const GORJETA_BANANABANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANANABANCA)
	comprada = true

static func gorjeta_bananabanca() -> int:
	return GORJETA_BANANABANCA if comprada else 0
