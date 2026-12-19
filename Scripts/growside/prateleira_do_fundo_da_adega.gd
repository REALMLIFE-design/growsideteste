class_name PrateleiraDoFundoDaAdega
extends RefCounted

## Fatia 2660: a prateleira do fundo da adega onde ficava a reserva do dono, semente que ninguem alcancava sem pedir

const PRECO_PRATFUNDO := 6829
const GORJETA_PRATFUNDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATFUNDO)
	comprada = true

static func gorjeta_pratfundo() -> int:
	return GORJETA_PRATFUNDO if comprada else 0
