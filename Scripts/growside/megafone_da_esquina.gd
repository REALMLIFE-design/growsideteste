class_name MegafoneDaEsquina
extends RefCounted

## Fatia 3585: Megafone da Esquina, O megafone da esquina chamava a visita para a promocao da banca..

const PRECO_SOM := 9248
const GORJETA_SOM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SOM)
	comprada = true

static func gorjeta_som() -> int:
	return GORJETA_SOM if comprada else 0
