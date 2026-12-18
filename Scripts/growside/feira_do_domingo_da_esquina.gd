class_name FeiraDoDomingoDaEsquina
extends RefCounted

## Fatia 2834: a feira de domingo da esquina juntava a vizinhanca toda na praça e a visita que passeava na feira de domingo levava o causo da semana inteira e cada visita rendia prata

const PRECO_FEIRADOMINGO := 7351
const GORJETA_FEIRADOMINGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIRADOMINGO)
	comprada = true

static func gorjeta_feiradomingo() -> int:
	return GORJETA_FEIRADOMINGO if comprada else 0
