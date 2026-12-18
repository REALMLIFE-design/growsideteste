class_name TacaDeSucoDoBar
extends RefCounted

## Fatia 1928: a taça de suco do bar servia o limonada com casca na borda do copo longo e o fregues que pedia a taça de suco do bar jurava que a casa tinha o limão mais amargo do bairro e cada visita rendia prata

const PRECO_tacasuco := 4633
const GORJETA_tacasuco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tacasuco)
	comprada = true

static func gorjeta_tacasuco() -> int:
	return GORJETA_tacasuco if comprada else 0
