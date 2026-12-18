class_name SacolaDaFrutaDaEsquina
extends RefCounted

## Fatia 2999: a sacola da fruta da esquina de papel pardo aguentava o quilo da manga e a visita que carregou a sacola da fruta pro vizinho ganhou a fatia do doce no caminho e cada visita rendia prata

const PRECO_SACOLAFRUTA := 7846
const GORJETA_SACOLAFRUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOLAFRUTA)
	comprada = true

static func gorjeta_sacolafruta() -> int:
	return GORJETA_SACOLAFRUTA if comprada else 0
