class_name BancaDaEsquina
extends RefCounted

## Fatia 2689: a banca da esquina de madeira descascada, base do vendedor ambulante que trocava trocado pro onibus

const PRECO_BANCA := 6916
const GORJETA_BANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCA)
	comprada = true

static func gorjeta_banca() -> int:
	return GORJETA_BANCA if comprada else 0
