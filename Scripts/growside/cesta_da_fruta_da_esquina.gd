class_name CestaDaFrutaDaEsquina
extends RefCounted

## Fatia 3154: a cesta da fruta da esquina de vime gasto juntou as sobras da banca pra oferta do fim da tarde e a visita que recebeu a cesta da fruta voltou no outro dia pra comprar em dobro e cada visita rendia prata

const PRECO_CESTAFRUTA := 8311
const GORJETA_CESTAFRUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTAFRUTA)
	comprada = true

static func gorjeta_cestafruta() -> int:
	return GORJETA_CESTAFRUTA if comprada else 0
