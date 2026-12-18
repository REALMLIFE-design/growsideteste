class_name MilhoDoBar
extends RefCounted

## Fatia 1828: o milho do bar estourava na panela com manteiga da casa e o fregues que dividia o milho do bar pedia o segundo com o mesmo par de garfos e cada visita rendia prata

const PRECO_milho := 4333
const GORJETA_milho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_milho)
	comprada = true

static func gorjeta_milho() -> int:
	return GORJETA_milho if comprada else 0
