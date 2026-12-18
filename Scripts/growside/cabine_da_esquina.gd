class_name CabineDaEsquina
extends RefCounted

## Fatia 2669: a cabine da esquina de porta vidracada, casulo de conversas e recados antes do orelhao existir

const PRECO_CABINE := 6856
const GORJETA_CABINE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CABINE)
	comprada = true

static func gorjeta_cabine() -> int:
	return GORJETA_CABINE if comprada else 0
