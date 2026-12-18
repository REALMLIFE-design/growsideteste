class_name CalhaDoFigoDaEsquina
extends RefCounted

## Fatia 3374: A calha de lata da banca do figo, que leva a agua da chuva pra longe das caixas de fruta.

const PRECO_CALHAFIGO := 8971
const GORJETA_CALHAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CALHAFIGO)
	comprada = true

static func gorjeta_calhafigo() -> int:
	return GORJETA_CALHAFIGO if comprada else 0
