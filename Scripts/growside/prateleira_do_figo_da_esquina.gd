class_name PrateleiraDoFigoDaEsquina
extends RefCounted

## Fatia 3304: A segunda caixa do figo, reservada para os figos maduros de casca rachada que vao direto pro doce.

const PRECO_PRATELEIRAFIGO := 8761
const GORJETA_PRATELEIRAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATELEIRAFIGO)
	comprada = true

static func gorjeta_prateleirafigo() -> int:
	return GORJETA_PRATELEIRAFIGO if comprada else 0
