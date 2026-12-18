class_name PesebreDaAdega
extends RefCounted

## Fatia 1345: o pesebre de barro no balcão da adega ficava armado o ano todo com os bonequinhos da vila e o fregues que trocava um boneco virava parte do presépio e cada visita rendia prata

const PRECO_PESEBRE := 2884
const GORJETA_PESEBRE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESEBRE)
	comprada = true

static func gorjeta_pesebre() -> int:
	return GORJETA_PESEBRE if comprada else 0
