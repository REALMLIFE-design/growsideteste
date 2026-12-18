class_name TampaDaTalhaDoAdego
extends RefCounted

## Fatia 2880: a tampa da talha do adego de barro coberto com o pano de linho guardava o vinho da festa da poeira e a visita que levantava a tampa da talha recebia o bafo do vinho antigo e cada visita rendia prata

const PRECO_TAMPATALHA := 7489
const GORJETA_TAMPATALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPATALHA)
	comprada = true

static func gorjeta_tampatalha() -> int:
	return GORJETA_TAMPATALHA if comprada else 0
