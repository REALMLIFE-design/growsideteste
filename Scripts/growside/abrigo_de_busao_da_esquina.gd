class_name AbrigoDeBusaoDaEsquina
extends RefCounted

## Fatia 2599: abrigo de lata com banco pra esperar o busao na esquina

const PRECO_ABRIGOBUSAO := 6646
const GORJETA_ABRIGOBUSAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABRIGOBUSAO)
	comprada = true

static func gorjeta_abrigobusao() -> int:
	return GORJETA_ABRIGOBUSAO if comprada else 0
