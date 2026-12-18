class_name MandiocaDaAdega
extends RefCounted

## Fatia 1820: a mandioca da adega vinha cozida na cesta do fundo e o fregues que petiscava a mandioca da adega pedia a manteiga da casa pra regar e cada visita rendia prata

const PRECO_mandioca := 4309
const GORJETA_mandioca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_mandioca)
	comprada = true

static func gorjeta_mandioca() -> int:
	return GORJETA_mandioca if comprada else 0
