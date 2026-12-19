class_name CaixoteDoAbacateDaEsquina
extends RefCounted

## Fatia 3079: o caixote do abacate da esquina guardava a fruta mole da sombra do toldo e a visita que escolheu do caixote do abacate acertou o ponto da colher na hora e cada visita rendia prata

const PRECO_CAIXOTEABACATE := 8086
const GORJETA_CAIXOTEABACATE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTEABACATE)
	comprada = true

static func gorjeta_caixoteabacate() -> int:
	return GORJETA_CAIXOTEABACATE if comprada else 0
