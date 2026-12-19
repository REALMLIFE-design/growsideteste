class_name EspelhoDoFundoDoBar
extends RefCounted

## Fatia 2548: O espelho do fundo do bar, rachado de lado, que mostra quem entra sem ninguem precisar virar a cabeca.

const PRECO_espfundo := 6493
const GORJETA_espfundo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_espfundo)
	comprada = true

static func gorjeta_espfundo() -> int:
	return GORJETA_espfundo if comprada else 0
