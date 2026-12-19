class_name TacaDeDegustacaoDaAdega
extends RefCounted

## Fatia 1915: a taça de degustação da adega girava o vinho contra a luz da prateleira e o fregues que provava da taça de degustação da adega escolhia a garrafa no olho e cada visita rendia prata

const PRECO_tacadegustacao := 4594
const GORJETA_tacadegustacao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tacadegustacao)
	comprada = true

static func gorjeta_tacadegustacao() -> int:
	return GORJETA_tacadegustacao if comprada else 0
