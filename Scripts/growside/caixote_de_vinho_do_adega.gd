class_name CaixoteDeVinhoDoAdega
extends RefCounted

## Fatia 3661: Caixote de Vinho da Adega, O caixote de vinho da adega transportava as garrafas com cuidado..

const PRECO_VINHO := 9324
const GORJETA_VINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VINHO)
	comprada = true

static func gorjeta_vinho() -> int:
	return GORJETA_VINHO if comprada else 0
