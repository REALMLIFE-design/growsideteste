class_name CadeadoDoPortaoDaEsquina
extends RefCounted

## Fatia 3519: Cadeado do portao, o cadeado do portao na esquina trancava a entrada da banca e protegia a marchand.

const PRECO_PORTAO := 9182
const GORJETA_PORTAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAO)
	comprada = true

static func gorjeta_portao() -> int:
	return GORJETA_PORTAO if comprada else 0
