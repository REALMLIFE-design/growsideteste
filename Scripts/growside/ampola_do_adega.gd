class_name AmpolaDoAdega
extends RefCounted

## Fatia 3671: Ampola da Adega, A ampola da adega guardava uma amostra especial do vinho da casa..

const PRECO_VINHO := 9334
const GORJETA_VINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VINHO)
	comprada = true

static func gorjeta_vinho() -> int:
	return GORJETA_VINHO if comprada else 0
