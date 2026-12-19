class_name CestoDeFrutasDaEsquina
extends RefCounted

## Fatia 3419: Cesto de frutas, o cesto de frutas na banca da esquina trazia cor e cheiro de feira para a rua.

const PRECO_CESTADEFRUTAS := 9082
const GORJETA_CESTADEFRUTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTADEFRUTAS)
	comprada = true

static func gorjeta_cestadefrutas() -> int:
	return GORJETA_CESTADEFRUTAS if comprada else 0
