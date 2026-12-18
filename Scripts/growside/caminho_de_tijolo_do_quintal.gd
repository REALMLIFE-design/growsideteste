class_name CaminhoDeTijoloDoQuintal
extends RefCounted

## Fatia 2291: caminho de tijolo que levava ao tanque e cada visita rendia prata

const PRECO_CAMTIJOLO := 5722
const GORJETA_CAMTIJOLO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAMTIJOLO)
	comprada = true

static func gorjeta_camtijolo() -> int:
	return GORJETA_CAMTIJOLO if comprada else 0
