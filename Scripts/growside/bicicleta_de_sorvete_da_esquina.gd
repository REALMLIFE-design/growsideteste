class_name BicicletaDeSorveteDaEsquina
extends RefCounted

## Fatia 1579: a bicicleta de sorvete da esquina tocava o sininho da tarde e a visita que corria atrás da biciclete comprava a casquinha do recreio e cada visita rendia prata

const PRECO_sorvete := 3586
const GORJETA_sorvete := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sorvete)
	comprada = true

static func gorjeta_sorvete() -> int:
	return GORJETA_sorvete if comprada else 0
