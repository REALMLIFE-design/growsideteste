class_name CestinhaDePãoDaAdega
extends RefCounted

## Fatia 1415: a cestinha de pão quente no balcão da adega abria o almoço da roda e o fregues que pegava o pão da ponta já pedia o pão do meio pra si e cada visita rendia prata

const PRECO_CESTINHA := 3094
const GORJETA_CESTINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTINHA)
	comprada = true

static func gorjeta_cestinha() -> int:
	return GORJETA_CESTINHA if comprada else 0
