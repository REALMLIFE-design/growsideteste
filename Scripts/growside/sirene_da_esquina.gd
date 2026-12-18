class_name SireneDaEsquina
extends RefCounted

## Fatia 2444: A sirene de fabrica reformada na esquina, que toca meio atrasada e a vizinhanca ja usa como despertador oficial do bairro.

const PRECO_sirene := 6181
const GORJETA_sirene := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sirene)
	comprada = true

static func gorjeta_sirene() -> int:
	return GORJETA_sirene if comprada else 0
