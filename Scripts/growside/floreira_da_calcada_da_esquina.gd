class_name FloreiraDaCalcadaDaEsquina
extends RefCounted

## Fatia 2074: a floreira da calcada da esquina floresceu o cimento cinza com o manjericão teimoso de sempre e a visita que pousou na floreira da calcada da esquina e cada visita rendia prata

const PRECO_FLOREIRACALC := 5071
const GORJETA_FLOREIRACALC := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLOREIRACALC)
	comprada = true

static func gorjeta_floreiracalc() -> int:
	return GORJETA_FLOREIRACALC if comprada else 0
