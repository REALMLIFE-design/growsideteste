class_name CovaDaSalsinhaDoQuintal
extends RefCounted

## Fatia 2886: a cova da salsinha do quintal perfume o ar da horta depois do chuvisco e a visita que cortava a salsinha da cova levava o cheiro pro tempero da carne assada e cada visita rendia prata

const PRECO_COVASALSINHA := 7507
const GORJETA_COVASALSINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVASALSINHA)
	comprada = true

static func gorjeta_covasalsinha() -> int:
	return GORJETA_COVASALSINHA if comprada else 0
