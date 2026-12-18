class_name ComedouroDosPombosDaEsquina
extends RefCounted

## Fatia 2744: o comedouro dos pombos da esquina era a tampinha de margarina pregada no muro e a visita que jogava o milho pros pombos da praça levava a sorte do bicho manso e cada visita rendia prata

const PRECO_COMEDOURO := 7081
const GORJETA_COMEDOURO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COMEDOURO)
	comprada = true

static func gorjeta_comedouro() -> int:
	return GORJETA_COMEDOURO if comprada else 0
