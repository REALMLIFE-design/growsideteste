class_name BueiroVelhoDaEsquina
extends RefCounted

## Fatia 2664: o bueiro velho da esquina que engolia a chuva e devolvia o cheiro de terra molhada que a vila amava

const PRECO_BUEIROVELHO := 6841
const GORJETA_BUEIROVELHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BUEIROVELHO)
	comprada = true

static func gorjeta_bueirovelho() -> int:
	return GORJETA_BUEIROVELHO if comprada else 0
