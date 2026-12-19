class_name RodeiroDeCarroDeBoiDoQuintal
extends RefCounted

## Fatia 2471: O rodeiro do carro de boi encostado no quintal, relíquia do tempo em que o avo levava feira ate a cidade estrada de barro.

const PRECO_rodeiro := 6262
const GORJETA_rodeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_rodeiro)
	comprada = true

static func gorjeta_rodeiro() -> int:
	return GORJETA_rodeiro if comprada else 0
