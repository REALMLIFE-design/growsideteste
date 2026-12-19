class_name TarpDeVentoDaEsquina
extends RefCounted

## Fatia 3770: Tarp de Vento da Esquina, O tarp de vento da esquina protegia a banca nos dias de vento forte..

const PRECO_VENTO := 9433
const GORJETA_VENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VENTO)
	comprada = true

static func gorjeta_vento() -> int:
	return GORJETA_VENTO if comprada else 0
