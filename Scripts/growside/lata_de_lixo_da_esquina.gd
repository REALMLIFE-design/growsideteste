class_name LataDeLixoDaEsquina
extends RefCounted

## Fatia 1604: a lata de lixo da esquina recebia a casca da laranja da vendedora da calçada e a visita que respeitava a lata ganhava o respeito da rua e cada visita rendia prata

const PRECO_lata := 3661
const GORJETA_lata := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lata)
	comprada = true

static func gorjeta_lata() -> int:
	return GORJETA_lata if comprada else 0
