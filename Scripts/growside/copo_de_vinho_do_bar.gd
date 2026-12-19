class_name CopoDeVinhoDoBar
extends RefCounted

## Fatia 3498: Copo de vinho, o copo de vinho no bar servia o gole da roda e alongava a conversa.

const PRECO_VINHO := 9161
const GORJETA_VINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VINHO)
	comprada = true

static func gorjeta_vinho() -> int:
	return GORJETA_VINHO if comprada else 0
