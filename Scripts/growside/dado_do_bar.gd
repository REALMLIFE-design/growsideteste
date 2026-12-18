class_name DadoDoBar
extends RefCounted

## Fatia 1708: o dado do bar decidia quem pagava a rodada no balcão de madeira e a visita que jogava o dado do bar apostava a vez da mesa e cada visita rendia prata

const PRECO_dado := 3973
const GORJETA_dado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_dado)
	comprada = true

static func gorjeta_dado() -> int:
	return GORJETA_dado if comprada else 0
