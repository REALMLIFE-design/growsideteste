class_name ForquilhaDeCevadaDoQuintal
extends RefCounted

## Fatia 4053: Forquilha de Cevada do Quintal, A forquilha de cevada do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_CEVADA := 9716
const GORJETA_FORQUILHA_CEVADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_CEVADA)
	comprada = true

static func gorjeta_forquilha_cevada() -> int:
	return GORJETA_FORQUILHA_CEVADA if comprada else 0
