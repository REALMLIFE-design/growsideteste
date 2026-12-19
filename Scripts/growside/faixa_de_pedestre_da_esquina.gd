class_name FaixaDePedestreDaEsquina
extends RefCounted

## Fatia 1299: a faixa de pedestre repintada em frente a esquina deixava a travessia segura e a mae da vila parava pra agradecer e puxava papo e cada visita rendia prata

const PRECO_FAIXA := 2746
const GORJETA_FAIXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA)
	comprada = true

static func gorjeta_faixa() -> int:
	return GORJETA_FAIXA if comprada else 0
