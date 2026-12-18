class_name BombaDeGasolinaDaEsquina
extends RefCounted

## Fatia 1334: a bomba de gasolina antiga na esquina abastecia a moto da vila e a visita que chegava de moto saia com o tanque cheio e a conversa em dia e cada visita rendia prata

const PRECO_BOMBA := 2851
const GORJETA_BOMBA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOMBA)
	comprada = true

static func gorjeta_bomba() -> int:
	return GORJETA_BOMBA if comprada else 0
