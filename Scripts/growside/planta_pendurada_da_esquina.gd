class_name PlantaPenduradaDaEsquina
extends RefCounted

## Fatia 1314: a planta pendurada no beiral da esquina caia em cascata verde e a visita parava pra perguntar o nome dela e levava um mudinha de presente e cada visita rendia prata

const PRECO_PLANTA := 2791
const GORJETA_PLANTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLANTA)
	comprada = true

static func gorjeta_planta() -> int:
	return GORJETA_PLANTA if comprada else 0
