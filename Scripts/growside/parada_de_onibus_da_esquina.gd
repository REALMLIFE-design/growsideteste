class_name ParadaDeÔnibusDaEsquina
extends RefCounted

## Fatia 1654: a parada de ônibus da esquina reunia a espera da manhã do trabalho e a visita que esperava a parada dividia o café da lancheira e cada visita rendia prata

const PRECO_parada := 3811
const GORJETA_parada := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_parada)
	comprada = true

static func gorjeta_parada() -> int:
	return GORJETA_parada if comprada else 0
