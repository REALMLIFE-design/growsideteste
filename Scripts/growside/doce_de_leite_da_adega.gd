class_name DoceDeLeiteDaAdega
extends RefCounted

## Fatia 1445: o doce de leite na tigela da adega era feito no fogão a lenha e a visita que provava o doce fechava o olho e pedia a receita de novo e cada visita rendia prata

const PRECO_doceleite := 3184
const GORJETA_doceleite := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_doceleite)
	comprada = true

static func gorjeta_doceleite() -> int:
	return GORJETA_doceleite if comprada else 0
