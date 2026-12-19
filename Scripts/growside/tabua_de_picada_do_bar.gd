class_name TabuaDePicadaDoBar
extends RefCounted

## Fatia 3505: Tabua de picada, a tabua de picada no bar servia os petiscos da roda e chamava conversa de balcao.

const PRECO_PICADA := 9168
const GORJETA_PICADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PICADA)
	comprada = true

static func gorjeta_picada() -> int:
	return GORJETA_PICADA if comprada else 0
