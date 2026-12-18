class_name PregoDaBancaDaEsquina
extends RefCounted

## Fatia 2924: o prego da banca da esquina torto de tanto sol pendurava o calendario da feira e a visita que olhou o calendario do prego da banca soube do dia do peixe e cada visita rendia prata

const PRECO_PREGOBANCA := 7621
const GORJETA_PREGOBANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PREGOBANCA)
	comprada = true

static func gorjeta_pregobanca() -> int:
	return GORJETA_PREGOBANCA if comprada else 0
