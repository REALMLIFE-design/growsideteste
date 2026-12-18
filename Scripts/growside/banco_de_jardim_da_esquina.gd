class_name BancoDeJardimDaEsquina
extends RefCounted

## Fatia 2069: o banco de jardim da esquina assentou a roda da calçada com o ferro curado de sempre e a turma que sentou no banco de jardim da esquina e cada visita rendia prata

const PRECO_BANCJARDIM := 5056
const GORJETA_BANCJARDIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCJARDIM)
	comprada = true

static func gorjeta_bancjardim() -> int:
	return GORJETA_BANCJARDIM if comprada else 0
