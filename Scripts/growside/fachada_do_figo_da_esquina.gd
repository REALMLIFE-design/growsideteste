class_name FachadaDoFigoDaEsquina
extends RefCounted

## Fatia 3384: A fachada pintada da banca do figo, verde desbotado que a rua inteira reconhece de longe.

const PRECO_FACHADAFIGO := 9001
const GORJETA_FACHADAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FACHADAFIGO)
	comprada = true

static func gorjeta_fachadafigo() -> int:
	return GORJETA_FACHADAFIGO if comprada else 0
