class_name AbajurDoPonto
extends RefCounted

## Fatia 2637: o abajur de pano na mesa de espera do ponto, luz amarelinha que deixava a sala de espera mais convidativa

const PRECO_ABAJUR := 6760
const GORJETA_ABAJUR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABAJUR)
	comprada = true

static func gorjeta_abajur() -> int:
	return GORJETA_ABAJUR if comprada else 0
