class_name FumeiroDaAdega
extends RefCounted

## Fatia 1515: o fumeiro de ripa no fundo da adega pendurava a carne salgada da semana e a visita que olhava o fumeiro pedia a fatia fina com o queijo da casa e cada visita rendia prata

const PRECO_fumeiro := 3394
const GORJETA_fumeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fumeiro)
	comprada = true

static func gorjeta_fumeiro() -> int:
	return GORJETA_fumeiro if comprada else 0
