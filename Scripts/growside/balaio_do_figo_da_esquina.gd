class_name BalaioDoFigoDaEsquina
extends RefCounted

## Fatia 3339: O balaio trançado da esquina, onde o figo que sobra da feira espera o preço cair um tostão.

const PRECO_BALAIOFIGO := 8866
const GORJETA_BALAIOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALAIOFIGO)
	comprada = true

static func gorjeta_balaiofigo() -> int:
	return GORJETA_BALAIOFIGO if comprada else 0
