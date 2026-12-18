class_name CasinhaDePomboDaEsquina
extends RefCounted

## Fatia 2534: A casinha de pombo da esquina, no poste da luz, onde o pombo corriere mora e o gato da rua faz vigilia.

const PRECO_caspombo := 6451
const GORJETA_caspombo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caspombo)
	comprada = true

static func gorjeta_caspombo() -> int:
	return GORJETA_caspombo if comprada else 0
