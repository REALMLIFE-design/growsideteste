class_name DoseiroDaAdega
extends RefCounted

## Fatia 1600: o doseiro da adega marcava a dose cheia da cachaça do balcão e o fregues que via o doseiro transbordar pedia a rodada da casa e cada visita rendia prata

const PRECO_doseiro := 3649
const GORJETA_doseiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_doseiro)
	comprada = true

static func gorjeta_doseiro() -> int:
	return GORJETA_doseiro if comprada else 0
