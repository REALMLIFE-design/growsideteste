class_name VentosaDoVidroDaEsquina
extends RefCounted

## Fatia 3480: Ventosa do vidro, a ventosa do vidro na esquina segurava o cartaz da banca e resistia ao vento.

const PRECO_VENTOSA := 9143
const GORJETA_VENTOSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VENTOSA)
	comprada = true

static func gorjeta_ventosa() -> int:
	return GORJETA_VENTOSA if comprada else 0
