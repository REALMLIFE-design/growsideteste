class_name FitaDeCebrinhaDaEsquina
extends RefCounted

## Fatia 2564: A fita de cebrinha da esquina, amarrada no poste, que o pessoal jura que espanta olho gordo e multa.

const PRECO_fitcebrinha := 6541
const GORJETA_fitcebrinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fitcebrinha)
	comprada = true

static func gorjeta_fitcebrinha() -> int:
	return GORJETA_fitcebrinha if comprada else 0
