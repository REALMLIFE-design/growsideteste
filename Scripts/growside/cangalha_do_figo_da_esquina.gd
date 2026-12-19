class_name CangalhaDoFigoDaEsquina
extends RefCounted

## Fatia 3379: A cangalha de madeira na esquina, que um dia carregou burro e hoje carrega caixa de figo.

const PRECO_CANGALHAFIGO := 8986
const GORJETA_CANGALHAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANGALHAFIGO)
	comprada = true

static func gorjeta_cangalhafigo() -> int:
	return GORJETA_CANGALHAFIGO if comprada else 0
