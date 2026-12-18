class_name ParadaDaEsquina
extends RefCounted

## Fatia 1684: a parada da esquina abrigava o ponto do ônibus da linha velha e a visita que esperava na parada da esquina rendia o papo da espera e cada visita rendia prata

const PRECO_parada := 3901
const GORJETA_parada := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_parada)
	comprada = true

static func gorjeta_parada() -> int:
	return GORJETA_parada if comprada else 0
