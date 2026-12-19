class_name VisorDaEsquina
extends RefCounted

## Fatia 2694: o visor da esquina da casa velha, janelinho de vao que vigiava quem chegava da feira sem ser visto

const PRECO_VISOR := 6931
const GORJETA_VISOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VISOR)
	comprada = true

static func gorjeta_visor() -> int:
	return GORJETA_VISOR if comprada else 0
