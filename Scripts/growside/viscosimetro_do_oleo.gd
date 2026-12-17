class_name ViscosimetroDoOleo
extends RefCounted

const PRECO_VISCOSIMETRO := 2311
const GORJETA_VISCOSIMETRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VISCOSIMETRO)
	comprada = true

static func gorjeta_viscosimetro() -> int:
	return GORJETA_VISCOSIMETRO if comprada else 0
