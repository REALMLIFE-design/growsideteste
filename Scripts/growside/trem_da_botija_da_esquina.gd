class_name TremDaBotijaDaEsquina
extends RefCounted

## Fatia 2779: o trem da botija da esquina passava apitando longe e a visita que via o trem passar no fim da tarde contava os vagoes com o dedo e cada visita rendia prata

const PRECO_TREMBOTIJA := 7186
const GORJETA_TREMBOTIJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TREMBOTIJA)
	comprada = true

static func gorjeta_trembotija() -> int:
	return GORJETA_TREMBOTIJA if comprada else 0
