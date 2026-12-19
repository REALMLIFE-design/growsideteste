class_name LatinhaDaEsquina
extends RefCounted

## Fatia 2524: A latinha da esquina, amassada no meio-fio, que a moçada chuta ao virar da esquina marcando ponto na brincadeira.

const PRECO_latcha := 6421
const GORJETA_latcha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_latcha)
	comprada = true

static func gorjeta_latcha() -> int:
	return GORJETA_latcha if comprada else 0
