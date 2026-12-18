class_name PosteDeMadeiraDaEsquina
extends RefCounted

## Fatia 1459: o poste de madeira na esquina segurava a lâmpada da rua e a visita que voltava da feira encostava o saco no poste e ficava prosando até escurecer e cada visita rendia prata

const PRECO_postemadeira := 3226
const GORJETA_postemadeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_postemadeira)
	comprada = true

static func gorjeta_postemadeira() -> int:
	return GORJETA_postemadeira if comprada else 0
