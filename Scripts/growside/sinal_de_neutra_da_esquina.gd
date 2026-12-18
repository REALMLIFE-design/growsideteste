class_name SinalDeNeutraDaEsquina
extends RefCounted

## Fatia 2389: Sinal de neutra pendurado na esquina e cada visita rendia prata

const PRECO_sinalneutra := 6016
const GORJETA_sinalneutra := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sinalneutra)
	comprada = true

static func gorjeta_sinalneutra() -> int:
	return GORJETA_sinalneutra if comprada else 0
